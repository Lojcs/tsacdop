# Tsacdop-Fork Changelog

## 0.10.4
Release date 2026/12/31

### Bugfixes
* @simon-birkholz - Missing media notification, missing text in menus, background playback not working with many languages; caused by blank labels used for missing strings.
* Downloaded audio files overwriting each other. If you have multiple episodes of a podcast that sound the same, please remove their downloads and redownload them. The player will show an error if an episode can't be played due to this.
* Auto remove downloads not working.
* Auto skip seconds at end crashing the app at startup.
* Audio player auto seeking to last episode's length after loading a new episode.
* Audio player not saving playback history correctly in some situations.
* Misc. race conditions.

### Ui fixes
* Episode detail download status button not displaying correct state.
* Podcast detail podcast description not opening.
* Long strings overflowing in some places.
* Playlist page history tab has missing entries, doesn't update when adding an episode to the current playlist.

### Translations
* German - Simon Birkholz

## 0.10.3
Release date 2026/11/12

### Bugfixes
* Shownotes formatting.
* Downloads manage screen.

### Other
* Fixed reproducible builds.

## 0.10.2
Release date 2026/11/11

### New
* Player speed reset button.
* Option to export opml as plain podcast list, grouped podcast list or both.

### Bugfixes
* Background sync race condition.
* Downloader not working on some devices.
* Exported OPML incompatibility.

### Ui fixes
* Player disc spin smoothing is consistent across screens.
* Podcast screen transition no longer clips the player.

### Other
* Added Github action for reproducible builds.
* Changed the downloader package to background_downloader.

## 0.10.1
Release date 2026/08/15

### Bugfixes
* Fixed the app freezing on launch if the first launch after updating to v0.10 was interrupted.

## 0.10.1-pre.1
Release date 2026/08/10

This is a pre release with logging active.

### New
* Added logging. There was a report of the app freezing (crashing) on v0.10.0, and I'm not sure if the bugfix below fixes it, so this release will log the update process and prompt to save the log if something goes wrong.

### Bugfixes
* Fixed the app freezing on launch if the first launch after updating to v0.10 was interrupted.

## 0.10.0
Release date 2026/08/04

### New
* Fully customizable notification.
* Option to kill the app when audio is stopped.
* Option to change default search method.
* Customizable default filters.
* Customizable home tabs.
* Customizable new episode criteria.
* Auto downloads can be globally disabled.
* Option to auto delete old downloads if storage exceeds a threshold.
* Customizable forbidden network types.
* Slider based speed changer.
* Full database backup & restore support.
* Option to pick categories to backup / restore.
* Option to encrypt backups.
* Tapping the displayed group name opens a list to change the group.

### Changed
* Rewrote settings storage and ui.
* Reworded and clarified some strings, made more strings translatable.
* Unknown episode length or sizes now show up as '?'.
* Play until end sleep timer mode can be used alongside timer.

### Removed
These options are superseeded by other options or cause complexity for little gain. If you'd like them back, please let me know.
* Right click episode popup menu.
* Option to change the default home screen / podcast groups screen.
* Option to change the audio panel height.
* Option to always hide new mark of a podcast.

### Bugfixes
* Incorrect play behaviors:
    * After downloading playing episode.
    * When finishing episode.
    * With sleep timer.
    * Without auto play.
* Deleted downloads remaining in list.
* Queue reorder doesn't refresh queue visual.
* Remove new mark button doesn't work. (Moved to multiselect)
* Status and navigation bar colors are properly transparent.

### Translations
* (new) German - mondstern
* Portuguese - Sergio Marques

## 0.9.3
Release date 2026/02/26

### New
* Revised episode card opening animation. New animation runs faster, looks better and supports predicitve back gestures.

### Bugfixes
* Fixed podcast groups graying out when home group is empty.

## 0.9.2
Release date 2025/11/11

### Bugfixes
* Fixed a bug causing the app to not open.
* Fixed web search body being unclickable.
* Fixed search slowing down with many existing subsciptions.

## 0.9.1
Release date 2025/11/03

### Bugfixes
* Fixed a bug causing podcast settings to be reset.
* Fixed issues preventing release on fdroid.

## 0.9.0
Release date 2025/10/13

### New
* New search ux that supports podcast apis and web search. Web search mode can also be used to directly add rss urls. The mode can be chosen using the buttons on the bottom, and tapping the button again lets you choose the provider.
* @Zig-VS-TypeScript-VS - Added new search engines.
* Added opml import progress popup. Opml import is significantly faster.
* Revised episode card opening animation.
* Audio seeks are buffered so multiple rapid seeks don't cause lag.

### Bugfixes
* Fixed bugs related to episode selection.
* Fixed playback state being lost erronously.
* Misc. bugfixes

### Other
* Rewrote podcast fetching logic. This greatly improves the speed of sync, search and opml import.
* Background sync battery usage reduced. This might also help with syncs consistently happening.
* Rewrote episode downloader.

## 0.8.3
Release date 2025/06/20

### New
* Android auto support.
* App performance improved.
* On episode and podcast pages the content appears instantly.

### Bugfixes
* Misc. bugfixes

### Other
* Simplified code to make it easier and faster.

## 0.8.2
Release date 2025/04/25

### Bugfixes
* Misc. bugfixes

### Removed
* Option to swap tap and long press to open popup menu

## 0.8.1
Release date 2025/04/24

### Bugfixes
* Misc. bugfixes

## 0.8.0
Release date 2025/04/24

This is the second release and there are less changes than the first so I'm writing a more detailed changelog.

### New
* Long pressing an episode turns on multi select mode instead of opening popup menu.
* Popup menu actions are moved to the multi select bar and apply to all selected episodes.
* Added haptic feedback for selecting episodes, can be configured in settings>appearance.
* For mouse input, right click opens popup menu, ctrl+click enables selection,  shift+click selects range.
* Episodes selected by batch selection options can be deselected.
* Added button to finalize batch selection without doing any action on the episodes.
* Total size and duration of all selected episodes is visible on an handle above the multi select bar. Clicking on the handle opens a panel to preview the selected episodes.
* Cookie notice on Ecosia is removed automatically. (cookies aren't kept)
* @Poussinou - Added fdroid badge to readme.

### Bugfixes
* Home screen tab layout settings work properly.
* Episodes selection properly persists across filter / sorting changes.
* Recently liked episodes remain liked after scrolling away and back.
* Duplicate episode versions are hidden from the podcast preview cards in home screen.
* Misc. bugfixes

### Other
* Refactored some code

## 0.7.3
Release date 2025/3/11

### Other
* Bundled fonts with the app so they aren't downloaded on the fly

## 0.7.2
Release date 2025/3/8

### Bug fixes
* Fixed the app crashing when playing anything

## 0.7.1
Release date 2025/3/7

### New features
* Subscribing to podcasts with many episodes is significantly faster.

### Bug fixes
* Fixed an issue where downloads could get stuck without the option to cancel or retry them.
* Prevented episodes from getting downloaded multiple times if another download is initiated before the first succeeds

## 0.7.0
Release date 2025/3/4

### New features
* Changed the looks of episode cards to make them more info dense across different sizes.
* Added color tinted backgrounds, curved corners and shadows to various ui elements. Real dark mode has accent color borders instead of backgrounds.
* Added new filter bar with more options. Multi-select bar also has more options.
* Home and podcast pages load next set of episodes before you reach the end so scrolling doesn't need to stop.
* Added animations in various places.
* Changes to episodes (liking, downloading, playing) now reflect to ui instantly.
* Different versions of the same podcast episode are now grouped together.
* Real dark mode can also be toggled by touching tsacdop in home screen.
* Replaced the 'seek to history position' button on the player with an undo seek button, history seek is now automatic.
* Replaced old search ui and search api support with in-app web search with rss link recognition. For now new podcasts can only be added with rss links
* Many other minor changes.

### Bug fixes
* Font size is now the same in dark and light mode.
* Most audio player / playlists bugs fixed.
* Fixed animations.
* Misc bugfixes.

### Other
* Notification layout is different due to Android 13 restrictions.

# Tsacdop Changelog

## 0.6.0
Release date 2021/2/27

### New features
* Load local folder as playlist
* Option to always hide new mark for podcast.
* Memory use reduced a lot
* Add reddit link

## 0.5.9

Release date 2021/2/11
### Bug fix

* Some podcasts subscribe failed.
* Update fastlane screenshots.

## 0.5.8
Release date 2021/2/9

### New features

* Artwork shownotes and chapters in player panel.
* Play without subscription, inside search result directly.

### Bug fix

* Episode download failed with '/' in title.

## 0.5.7
Release date 2021/1.31
For frdoid

## 0.5.6
Release date 2021/1.28

### Bug fix
* Image saved wrongly after subscribe new podcast.

## 0.5.5
Release date 2021/1/25

### Bugs fix
* Position not saved after player stpoped.
* Wrongly remove episodes from playlist when get back from playlist page.
* Player crash on OP5T.

### Minor change
* Playlist page UI update.

## 0.5.4
Release date 2021/1/9

### New feature
* Support podcastindex namespace podcast:funding, 

### Minor change
* Podcast detail page UI update. 

### Bug fix
* Custom rss link subscribe error.

## 0.5.3
Release date 2021/1/7

### Minor change
* Option to open playlist page by default.
* Option to open podcast list page instead of group page.
* Add remove new mark buttong in podcast page.

## 0.5.2

Release date 2021/1/3
First release in 2021

### New features
* Custom playlist support.
* Playlist page redesign.
* Podcast detail page and group management page UI update.
* Add remove new mark button in recent tab antion bar.
* Support time setting in sleep mode.

### Minor change
* Remove add new to playlist button.
* Groups management perfomance improved.
* Podcast page opennning animation improved.

## 0.5.1

Release date 2020/11/1

### Bug fixed

* ListenNotes search error.
* Sync podcasts marked as never auto update.
* Download failed when network is busy.

### Minor change

* User can add episode to the top of playlist in popup menu.
* Show podcast name in episode detail page.
* Tap pocdast avatar in episode card to open podcast page.

## 0.5.0

Release date 2020/10/13

### New fewtures

* Support multi select on recent and favorite tab.
* Select all/ select before/ select after.
* Option to delete episode download file when played.
* OPtion to mark as listened after skipped.

### Bug fixed

* Feed pubdate parse error.
* Episodes load with initial position failed.

### Minor changes

* Single colume layout update.
* About page UI update.
* More smooth animation when open podcast detail page.
* Change sort by button style in podcast detail page.
* Auto rewind 3 seconds when resuming from paused state.

## 0.4.20

Release date 2020/10/3

### Bug fixed

* Rss feed parse error.

## 0.4.19

Release date 2020/10/1

### New features

* Set podcastindex as  default search engine.
* Option to hide podcast discovery in search page.
* Italian translation support, thanks Edoardo.

### Bug fixed

* Mark all listened error.

## 0.4.18

Release date 2020/9/27

### New features

* Support gpodder.net sync.
* Portuguese translation, thanks Bruno.
* Turn off auto update for podcast.
* Pull to refresh in recent tab, supports group update.

### Minor changes

* Longpress 'see all' to open full podcast list.

## 0.4.17

Release date 2020/9/16

### Bug fixed

* Remove notification after app removed from recent.

## 0.4.16

Release date 2020/9/15

### New features

* Discovery feature in search page.
* Multi select in podcast page.
* Customize the speed options available.

### Bugs fixed

* Fix download error when podcast name includes /.
* Make the group name editable directly.
* Fixed shownote timestamp click error.

### Minor changes

* Update donate button UI.

## 0.4.15

Release date 2020/8/30

### New features

* Option to change notification panel layout.
* Option to change show notes font style.
* Option to hide listened default.
* Change skip next/previous to fastForward/rewind on headset click.

### Bugs fixed

* Download error when filename too long.

### Minor change

* Update download button style and downloaded indicator style.
* Add 1.1 to speed setting.
* Add 5s to skip seconds setting.

## 0.4.14

Release date 2020/8/20
Only for izzyonandroid.

## 0.4.13

Release date 2020/8/19

### Bugs fixed

* Downloaded episode play error, you might need to redownload the episode.

## 0.4.12

Release date 2020/8/15

### Bugs fixed

* Crash when reorder episodes or podcasts.
* Popup menu setting import bug.
* Default language failed to load.

### Minor changes

* Change language|feedback|podcast settings to button sheet.
* Add history in home playlist button.
* History page UI improved.

## 0.4.11

Release date 2020/8/12

### New features

* Boost volume. You can change boost level in settings.
* You can tap time stamp to skip instantly in shownote when the episode is playing.
* Add history list in playlist page.
* You can also mark not listened now.

### Minor change

* Improved time picker UI.
* Add episode setting page.

### Bugs fix

* Play record didn't saved after stop playing.
* Network error message didn't disapear after skip to next.
* Fireside avatar load error.

## 0.4.10

Release date 2020/8/6

### Bugs fixed

* Episdoe date parse error.
* Play from start after interrupt.
* Playlist in player unstable.
* Language setting not saved after restart app.

### Minor change

* Fast forward and rewind buttons UI changed.

## v0.4.9

Release date 2020/8/1

### New features

* Player UI redesign.
* Added player height setting.
* Added skip silence feature.

### Bugs fixed

* Language fixs. (Thanks to Atrate)
* Make app movable to SD card. (Thanks to Atrate)

### Minor change

* Episode page open animation improved.
* Podcast page load faster than before.
* Removed unnecessary scroll overlay effect.
* Episode page bottom menu hide when scroll down. 

## v0.4.8

Release date 2020/7/25

### New features

* Filter in podcast detail page, you can also hide listened episodes.
* Search result ui improved, you can see more info for result.
* Update audio service to latest version.
* Support fast forward seconds and rewind seconds customize.
* Add Franch language support(beta).
* Add translators in about page.

### Bugs fixed

* Icon issue on below android 8 devices.

### Minor change

* Download button ui improved.
* Title changed to scrollable in episode detail page.
* Real dark theme improved.
* Add dot indicator in popup menu.
* Tap logo in homepage to toggle theme.

## v0.4.7

Release date 2020/7/18

### Bugs fixed

* Ompl files form other platform import error.
* Audio cache did't work.

## v0.4.6

Release date 2020/7/17

### Bugs fixed

* Mark listened not work.
* Recover subscribe wrong group.

## v0.4.5

Release date 2020/7/16

## New features

* OPML backup file supports group.
* Add settings backup and restore.
* Enable R8 and dart obfuscate.

## Bugs fixed

* OPML import not shown in group.

## Minor UI change

* Tap logo in homepage to toggle theme mode.
* Change subscribe button style.
* Improve history chart style.

## v0.4.0

Release date 2020/7/9

### New features

* Localization, changed all UI strings in app to support locale, support languages include en & zh right now.
* Changed episode popup menu UI, add a switch to tap to open popup men.

### Minor UI change

* Improve dropdown menu UI.
* Change icons color in setting page.
* Improve player panel animation.
* Add scroll bar in libraries page.

## v0.3.6

Release date 2020/6/30

### New feature

* Add sleep timer settings. include default time, auto start sleep timer, etc.

### Bug fixed

* Crash on stop player.
* Some download file didn't auto deleted.

## v0.3.5

Release date 2020/6/20
This is a energency release.

### Bugs fixed

* Crashed in download page or button after remove a podcast. Add episode check when load tasks from flutterdownloader.

### Minor UI change

* Add buy me a coffee in about page.
* Remove progress number in download list in failed task, change refresh icon color to red.

## v0.3.4

Release date 2020/6/16

### New Feature

* Support auto download new episodes, you can choose which podcast you want to auto download, you can also set if download using cellular data.
* Support auto delete downloaded episode, you can set days before delete.
* Support customize episode popup menu, you can add options you most want, **Like** | **Mark Listened** | **Download** newly added.
* Improved downloaded file manager, you can now sort downloads by date or size, you can also only view listened downloads.

### Minor UI Change

* Removed the listened indicator, increased the color difference for listened episodes.
* Add text in podcast manage page menu.
* Change episode shownote font to Martel.

### Bugs Fixed

* Auto play when receive notification.
* Lose podcast when import OMPL file.

### Other

* Add privacy policy.
