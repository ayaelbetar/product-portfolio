# Acceptance criteria for Read-along highlighting (fictional product).
# Each scenario names the requirement it covers, so it traces back to the PRD.

Feature: Read-along highlighting
  As a parent of an early reader
  I want each word highlighted as the audio reads it
  So that my child connects spoken and written words

  Background:
    Given read-along is enabled for the child "Youssef", age 7
    And the book "The Moon Fox" has audio and word timings

  @RA-1
  Scenario: The spoken word is highlighted
    When audio plays on page 1
    Then the word being spoken is highlighted
    And the highlight is never more than 150 ms away from the audio

  @RA-2
  Scenario: Arabic text is followed right to left
    Given the book "ثعلب القمر" in Arabic with word timings
    When audio plays a line that wraps onto the next line
    Then words are highlighted from right to left
    And the highlight moves to the start of the next line on the right

  @RA-3
  Scenario Outline: Playback controls keep the highlight in sync
    Given audio is playing on page 2
    When I <action>
    Then the highlighted word matches the audio position

    Examples:
      | action                      |
      | pause and resume            |
      | seek 5 seconds forward      |
      | seek 5 seconds back         |
      | turn to page 3 by swiping   |

  @RA-4
  Scenario: Tap a word to hear it again
    Given audio is playing on page 1
    When I tap the word "fox"
    Then the audio for "fox" plays once
    And playback continues from where it was

  @RA-5
  Scenario: Turning highlighting off is remembered per child
    When I turn read-along off in the reader
    And I close and reopen the app
    Then "Youssef" sees no highlighting
    But another child on the account still has read-along on

  @RA-6
  Scenario: A book without timings plays as before
    Given the book "Rain on the Roof" has audio but no word timings
    When audio plays
    Then no word is highlighted
    And no error is shown

  @RA-7
  Scenario: The highlight is visible without colour
    When a word is highlighted
    Then its contrast ratio with the page is at least 3:1
    And it is also underlined

  @RA-8
  Scenario: Screen readers are not interrupted
    Given VoiceOver is on
    When audio plays and words are highlighted
    Then the screen reader focus does not move
    And no highlight change is announced

  @RA-9 @performance
  Scenario: Page turns stay fast
    Given a low-end Android test device
    When I turn 50 pages with read-along on
    Then the 95th percentile page-turn time is under 300 ms

  @RA-10 @offline
  Scenario: Highlighting works offline
    Given "The Moon Fox" was downloaded
    And the device is offline
    When audio plays
    Then words are highlighted as they would be online

  @edge
  Scenario: Out-of-sync timings never show a wrong highlight
    Given the word timings for "The Lighthouse Keeper" drift from the audio by more than 500 ms
    When audio plays
    Then highlighting stops for that book
    And a "readalong_sync_error" event is sent with the drift
