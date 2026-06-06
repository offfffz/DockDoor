@testable import DockDoor
import Testing

struct TabSiblingDedupeTests {
    @Test func noTabGroupKeepsAll() {
        let survivors = AXUIElement.selectTabDedupSurvivors(
            windowTitles: ["A", "B", "C"],
            focusedIndex: 1,
            tabTitles: []
        )
        #expect(survivors == [0, 1, 2])
    }

    @Test func focusedTabKeptOthersInGroupDropped() {
        let survivors = AXUIElement.selectTabDedupSurvivors(
            windowTitles: ["tab-a", "tab-b", "tab-c"],
            focusedIndex: 1,
            tabTitles: ["tab-a", "tab-b", "tab-c"]
        )
        #expect(survivors == [1])
    }

    @Test func nonTabWindowsCoexistWithFocusedTab() {
        let survivors = AXUIElement.selectTabDedupSurvivors(
            windowTitles: ["other-window", "tab-a", "tab-b"],
            focusedIndex: 1,
            tabTitles: ["tab-a", "tab-b"]
        )
        #expect(survivors == [0, 1])
    }

    @Test func focusedOutsideTabGroupFallsBackToFirstSibling() {
        let survivors = AXUIElement.selectTabDedupSurvivors(
            windowTitles: ["tab-a", "tab-b", "other"],
            focusedIndex: 2,
            tabTitles: ["tab-a", "tab-b"]
        )
        #expect(survivors == [0, 2])
    }

    @Test func nilFocusedDropsAllSiblings() {
        // The caller appends the focused window itself when it is absent
        // from the list, so no sibling survivor is needed.
        let survivors = AXUIElement.selectTabDedupSurvivors(
            windowTitles: ["tab-a", "tab-b"],
            focusedIndex: nil,
            tabTitles: ["tab-a", "tab-b"]
        )
        #expect(survivors == [])
    }

    @Test func duplicateTitlesDoNotOverCollapse() {
        let survivors = AXUIElement.selectTabDedupSurvivors(
            windowTitles: ["tab-a", "tab-a", "other"],
            focusedIndex: 0,
            tabTitles: ["tab-a"]
        )
        // Both index 0 and 1 share "tab-a"; only focused survives.
        #expect(survivors == [0, 2])
    }
}
