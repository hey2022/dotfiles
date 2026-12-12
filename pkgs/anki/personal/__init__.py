"""Personal Anki keybinds.

Reviewer:
  Ctrl+Shift+E  Empty Cards
  Ctrl+Alt+C    Copy "nid:<id> cid:<id>" of the current card

Browser:
  Ctrl+Alt+C    Copy "nid:<id> cid:<id>" of each selected card, one per line
"""

from typing import Sequence

from anki.cards import CardId
from aqt import gui_hooks, mw
from aqt.browser import Browser
from aqt.qt import QAction, QApplication, QKeySequence
from aqt.utils import tooltip


def copy_ids(card_ids: Sequence[CardId]) -> None:
    if not card_ids:
        return
    lines = [f"nid:{mw.col.get_card(cid).nid} cid:{cid}" for cid in card_ids]
    QApplication.clipboard().setText("\n".join(lines))
    tooltip(f"Copied {lines[0]}" if len(lines) == 1 else f"Copied {len(lines)} card ids")


def copy_current_card() -> None:
    card = mw.reviewer.card
    if card is None:
        return
    copy_ids([card.id])


def add_reviewer_shortcuts(state: str, shortcuts: list) -> None:
    if state != "review":
        return
    shortcuts.append(("Ctrl+Shift+E", mw.onEmptyCards))
    shortcuts.append(("Ctrl+Alt+C", copy_current_card))


def add_browser_shortcuts(browser: Browser) -> None:
    action = QAction("Copy Card/Note IDs", browser)
    action.setShortcut(QKeySequence("Ctrl+Alt+C"))
    action.triggered.connect(lambda: copy_ids(browser.selected_cards()))
    browser.form.menu_Cards.addAction(action)


gui_hooks.state_shortcuts_will_change.append(add_reviewer_shortcuts)
gui_hooks.browser_menus_did_init.append(add_browser_shortcuts)
