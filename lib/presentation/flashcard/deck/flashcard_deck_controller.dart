import 'package:aio/core/state_management/base_controller.dart';
import 'package:aio/domain/entities/flashcard.dart';
import 'package:aio/domain/repo_abs/flashcard_repo_abs.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Studies the not yet remembered cards of one category.
///
/// Swiping wraps around: the last card is followed by the first one.
class FlashcardDeckController extends BaseController {
  FlashcardDeckController(
    this.categoryId, {
    this.order = FlashcardOrder.random,
  });

  final int categoryId;

  /// To become a user setting.
  final FlashcardOrder order;

  FlashcardRepo get _repo => Get.find();

  List<Flashcard> cards = [];
  int index = 0;
  bool loading = true;

  /// Kept while swiping, so the user can hide explanations to test themselves.
  bool showExplain = true;

  /// The card that was just marked, while it can still be undone.
  Flashcard? undoCard;
  int _undoIndex = 0;

  PageController pageController = PageController();

  /// Changes whenever [cards] does, to rebuild the pager on the right page.
  int revision = 0;

  @override
  void onInit() {
    super.onInit();
    loadCards();
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  Future<void> loadCards() async {
    try {
      cards = await _repo.getCards(categoryId, order: order);
      _showAt(0);
    } catch (e) {
      debugPrint('Load flashcards failed: $e');
      showSnackBar('Cannot load flashcards'.tr);
    }
    loading = false;
    if (!isClosed) update();
  }

  void onPageChanged(int page) {
    index = page % cards.length;
    undoCard = null;
    update();
  }

  void toggleExplain() {
    showExplain = !showExplain;
    update();
  }

  Future<void> onRemember(Flashcard card) async {
    if (!await _setRemembered(card, true)) return;
    final at = cards.indexWhere((c) => c.id == card.id);
    if (at < 0) return; // Tapped twice.
    cards.removeAt(at);
    undoCard = card;
    _undoIndex = at;
    _showAt(at < cards.length ? at : 0);
    update();
  }

  Future<void> onUndo() async {
    final card = undoCard;
    if (card == null) return;
    undoCard = null;
    if (!await _setRemembered(card, false)) return;
    final at = _undoIndex.clamp(0, cards.length);
    cards.insert(at, card);
    _showAt(at);
    update();
  }

  /// Shows every card of the category again.
  Future<void> onStudyAgain() async {
    try {
      await _repo.resetCategory(categoryId);
    } catch (e) {
      debugPrint('Reset flashcards failed: $e');
      showSnackBar('Cannot update the card'.tr);
      return;
    }
    undoCard = null;
    await loadCards();
  }

  Future<bool> _setRemembered(Flashcard card, bool remembered) async {
    try {
      await _repo.setRemembered(card.id, remembered);
      return !isClosed;
    } catch (e) {
      debugPrint('Update flashcard failed: $e');
      showSnackBar('Cannot update the card'.tr);
      return false;
    }
  }

  /// Replaces the pager so that it opens on [cards] at [newIndex].
  void _showAt(int newIndex) {
    index = newIndex;
    final old = pageController;
    // Starts far from page 0 so that both directions can be swiped.
    pageController = PageController(
      initialPage: cards.length > 1 ? cards.length * 1000 + newIndex : 0,
    );
    revision++;
    // The old one is still attached until the next frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
    WidgetsBinding.instance.scheduleFrame();
  }
}
