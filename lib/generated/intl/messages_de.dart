// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a de locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'de';

  static String m0(groupName, count) =>
      "${Intl.plural(count, zero: '', one: '${count} Episode aus ${groupName} zur Wiedergabeliste hinzugefügt', other: '${count} Episoden aus ${groupName} zur Wiedergabeliste hinzugefügt')}";

  static String m1(count) =>
      "${Intl.plural(count, zero: '', one: '${count} Episode zur Wiedergabeliste hinzugefügt', other: '${count} Episoden zur Wiedergabeliste hinzugefügt')}";

  static String m2(count) =>
      "${Intl.plural(count, zero: 'Heute', one: 'Vor ${count} Tag', other: 'Vor ${count} Tagen')}";

  static String m3(count) =>
      "${Intl.plural(count, zero: '${count} Tage', one: '${count} Tag', other: '${count} Tage')}";

  static String m4(count) =>
      "${Intl.plural(count, zero: '', one: 'Episode', other: 'Episoden')}";

  static String m5(type) => "Filter: ${type}";

  static String m6(time) => "Von ${time}";

  static String m7(icon) => "Tippe auf ${icon}, um nach Podcasts zu suchen";

  static String m8(count) =>
      "${Intl.plural(count, zero: 'Gruppe', one: 'Gruppe', other: 'Gruppen')}";

  static String m9(host) => "Gehostet auf ${host}";

  static String m10(count) =>
      "${Intl.plural(count, zero: 'In dieser Stunde', one: 'Vor ${count} Stunde', other: 'Vor ${count} Stunden')}";

  static String m11(count) =>
      "${Intl.plural(count, zero: '0 Stunden', one: '${count} Stunde', other: '${count} Stunden')}";

  static String m12(service) => "Mit ${service} verbinden";

  static String m13(filePath) => "Lokale Episode unter ${filePath}";

  static String m14(userName) => "Angemeldet als ${userName}";

  static String m15(count) =>
      "${Intl.plural(count, zero: 'Gerade eben', one: 'Vor ${count} Minute', other: 'Vor ${count} Minuten')}";

  static String m16(count) =>
      "${Intl.plural(count, zero: '0 Min.', one: '${count} Min.', other: '${count} Min.')}";

  static String m17(count) =>
      "${Intl.plural(count, zero: '${count} Monate', one: '${count} Monat', other: '${count} Monate')}";

  static String m18(title) => "Wird abonniert: ${title}";

  static String m19(title) =>
      "Abonnieren fehlgeschlagen, Podcast existiert bereits: ${title}";

  static String m20(title) => "Erfolgreich abonniert: ${title}";

  static String m21(title) => "Wird aktualisiert: ${title}";

  static String m22(title) => "Aktualisieren fehlgeschlagen: ${title}";

  static String m23(count) =>
      "${Intl.plural(count, zero: '', one: 'Podcast', other: 'Podcasts')}";

  static String m24(date) => "Veröffentlicht am ${date}";

  static String m25(date) => "Entfernt am ${date}";

  static String m26(count) =>
      "${Intl.plural(count, zero: '0 Sek.', one: '${count} Sek.', other: '${count} Sek.')}";

  static String m27(count) =>
      "${Intl.plural(count, zero: 'Gerade eben', one: 'Vor ${count} Sekunde', other: 'Vor ${count} Sekunden')}";

  static String m28(count) => "${count} ausgewählt";

  static String m29(time) => "Zuletzt bei ${time}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "aboutDes": MessageLookupByLibrary.simpleMessage(
      "Tsacdop-Fork ist ein eleganter und anpassbarer Podcast-Player, der mit Flutter entwickelt wurde.",
    ),
    "add": MessageLookupByLibrary.simpleMessage("Hinzufügen"),
    "addEpisodeGroup": m0,
    "addNewEpisodeAll": m1,
    "addNewEpisodeTooltip": MessageLookupByLibrary.simpleMessage(
      "Neue Episoden zur Wiedergabeliste hinzufügen",
    ),
    "addSomeGroups": MessageLookupByLibrary.simpleMessage(
      "Einige Gruppen hinzufügen",
    ),
    "after": MessageLookupByLibrary.simpleMessage("Nach"),
    "all": MessageLookupByLibrary.simpleMessage("Alle"),
    "apiSearch": MessageLookupByLibrary.simpleMessage("API-Suche"),
    "autoDownload": MessageLookupByLibrary.simpleMessage(
      "Automatischer Download",
    ),
    "back": MessageLookupByLibrary.simpleMessage("Zurück"),
    "before": MessageLookupByLibrary.simpleMessage("Vorher"),
    "between": MessageLookupByLibrary.simpleMessage("Zwischen"),
    "boostVolume": MessageLookupByLibrary.simpleMessage("Lautstärke erhöhen"),
    "buffering": MessageLookupByLibrary.simpleMessage("Pufferung"),
    "cancel": MessageLookupByLibrary.simpleMessage("ABBRECHEN"),
    "capitalDefault": MessageLookupByLibrary.simpleMessage("Standard"),
    "cellularConfirm": MessageLookupByLibrary.simpleMessage(
      "Warnung zu Mobilfunkdaten",
    ),
    "cellularConfirmDes": MessageLookupByLibrary.simpleMessage(
      "Bist du sicher, dass du mobile Daten zum Herunterladen verwenden möchtest?",
    ),
    "changeLayout": MessageLookupByLibrary.simpleMessage("Layout ändern"),
    "changelog": MessageLookupByLibrary.simpleMessage("Änderungsprotokoll"),
    "chooseA": MessageLookupByLibrary.simpleMessage("Wähle eine"),
    "clear": MessageLookupByLibrary.simpleMessage("Leeren"),
    "clearAll": MessageLookupByLibrary.simpleMessage("Alle entfernen"),
    "close": MessageLookupByLibrary.simpleMessage("Schließen"),
    "color": MessageLookupByLibrary.simpleMessage("Farbe"),
    "confirm": MessageLookupByLibrary.simpleMessage("BESTÄTIGEN"),
    "confirmation": MessageLookupByLibrary.simpleMessage("Bestätigung"),
    "contribute": MessageLookupByLibrary.simpleMessage("Mitwirken"),
    "createNewPlaylist": MessageLookupByLibrary.simpleMessage(
      "Neue Wiedergabeliste",
    ),
    "darkMode": MessageLookupByLibrary.simpleMessage("Dunkler Modus"),
    "daysAgo": m2,
    "daysCount": m3,
    "defaultQueueReminder": MessageLookupByLibrary.simpleMessage(
      "Dies ist die Standardwarteschlange, die nicht entfernt werden kann.",
    ),
    "defaultSearchEngine": MessageLookupByLibrary.simpleMessage(
      "Standard-Podcast-Suchmaschine",
    ),
    "defaultSearchEngineDes": MessageLookupByLibrary.simpleMessage(
      "Wähle die Standard-Podcast-Suchmaschine",
    ),
    "delete": MessageLookupByLibrary.simpleMessage("Löschen"),
    "deleted": MessageLookupByLibrary.simpleMessage("Gelöscht"),
    "deletedEpisodeDesc": MessageLookupByLibrary.simpleMessage(
      "Diese Episode wurde aus der Datenbank gelöscht",
    ),
    "deletedPodcastDesc": MessageLookupByLibrary.simpleMessage(
      "Dieser Podcast wurde aus der Datenbank gelöscht",
    ),
    "deselectAll": MessageLookupByLibrary.simpleMessage("Alle abwählen"),
    "details": MessageLookupByLibrary.simpleMessage("Details"),
    "developer": MessageLookupByLibrary.simpleMessage("Entwickler"),
    "developerOriginal": MessageLookupByLibrary.simpleMessage(
      "Ursprünglicher Entwickler",
    ),
    "deviceStorage": MessageLookupByLibrary.simpleMessage("Gerätespeicher"),
    "disabled": MessageLookupByLibrary.simpleMessage("Deaktiviert"),
    "dismiss": MessageLookupByLibrary.simpleMessage("Ausblenden"),
    "displayVersion": MessageLookupByLibrary.simpleMessage(
      "Angezeigte Version",
    ),
    "done": MessageLookupByLibrary.simpleMessage("Fertig"),
    "download": MessageLookupByLibrary.simpleMessage("Download"),
    "downloadDate": MessageLookupByLibrary.simpleMessage("Download-Datum"),
    "downloadRemovedToast": MessageLookupByLibrary.simpleMessage(
      "Download entfernt",
    ),
    "downloadStart": MessageLookupByLibrary.simpleMessage("Herunterladen"),
    "downloaded": MessageLookupByLibrary.simpleMessage("Heruntergeladen"),
    "downloading": MessageLookupByLibrary.simpleMessage("Herunterladen"),
    "duration": MessageLookupByLibrary.simpleMessage("Dauer"),
    "editGroupName": MessageLookupByLibrary.simpleMessage(
      "Gruppennamen bearbeiten",
    ),
    "endOfEpisode": MessageLookupByLibrary.simpleMessage("Ende der Episode"),
    "episode": m4,
    "fastForward": MessageLookupByLibrary.simpleMessage("Schnell vorwärts"),
    "fastRewind": MessageLookupByLibrary.simpleMessage("Schnell rückwärts"),
    "featureDiscoveryEditGroup": MessageLookupByLibrary.simpleMessage(
      "Zum Bearbeiten auf die Gruppe tippen",
    ),
    "featureDiscoveryEditGroupDes": MessageLookupByLibrary.simpleMessage(
      "Du kannst hier den Gruppennamen ändern oder die Gruppe löschen, aber die Hauptgruppe kann nicht bearbeitet oder gelöscht werden",
    ),
    "featureDiscoveryEpisode": MessageLookupByLibrary.simpleMessage(
      "Episodenansicht",
    ),
    "featureDiscoveryEpisodeDes": MessageLookupByLibrary.simpleMessage(
      "Durch längeres Drücken wird die Episode abgespielt oder zu einer Wiedergabeliste hinzugefügt.",
    ),
    "featureDiscoveryEpisodeTitle": MessageLookupByLibrary.simpleMessage(
      "Lange drücken, um die Episode sofort abzuspielen",
    ),
    "featureDiscoveryGroup": MessageLookupByLibrary.simpleMessage(
      "Tippen, um eine Gruppe hinzuzufügen",
    ),
    "featureDiscoveryGroupDes": MessageLookupByLibrary.simpleMessage(
      "Die Hauptgruppe ist die Standardgruppe für neue Podcasts. Du kannst neue Gruppen erstellen, Podcasts dorthin verschieben sowie sie mehreren Gruppen gleichzeitig hinzufügen.",
    ),
    "featureDiscoveryGroupPodcast": MessageLookupByLibrary.simpleMessage(
      "Lange drücken, um Podcasts neu anzuordnen",
    ),
    "featureDiscoveryGroupPodcastDes": MessageLookupByLibrary.simpleMessage(
      "Tippe, um weitere Optionen zu sehen, oder drücke lange, um Podcasts in der Gruppe neu anzuordnen.",
    ),
    "featureDiscoveryOMPL": MessageLookupByLibrary.simpleMessage(
      "Tippen, um OPML zu importieren",
    ),
    "featureDiscoveryOMPLDes": MessageLookupByLibrary.simpleMessage(
      "Hier kannst du OPML-Dateien importieren, die Einstellungen öffnen oder alle Podcasts auf einmal aktualisieren.",
    ),
    "featureDiscoveryPlaylist": MessageLookupByLibrary.simpleMessage(
      "Tippen, um die Wiedergabeliste zu öffnen",
    ),
    "featureDiscoveryPlaylistDes": MessageLookupByLibrary.simpleMessage(
      "Du kannst Episoden selbst zu Wiedergabelisten hinzufügen. Episoden werden automatisch aus Wiedergabelisten entfernt, wenn sie abgespielt wurden.",
    ),
    "featureDiscoveryPodcast": MessageLookupByLibrary.simpleMessage(
      "Podcast-Ansicht",
    ),
    "featureDiscoveryPodcastDes": MessageLookupByLibrary.simpleMessage(
      "Durch Tippen auf „Alle anzeigen“ können Gruppen hinzugefügt oder Podcasts verwaltet werden.",
    ),
    "featureDiscoveryPodcastTitle": MessageLookupByLibrary.simpleMessage(
      "Vertikal scrollen, um die Gruppe zu wechseln",
    ),
    "featureDiscoverySearch": MessageLookupByLibrary.simpleMessage(
      "Tippen, um nach Podcasts zu suchen",
    ),
    "featureDiscoverySearchDes": MessageLookupByLibrary.simpleMessage(
      "Du kannst nach Podcast-Titel, Stichwort oder RSS-Link suchen, um neue Podcasts zu abonnieren.",
    ),
    "feedbackEmail": MessageLookupByLibrary.simpleMessage("Schreib mir"),
    "feedbackGithub": MessageLookupByLibrary.simpleMessage("Problem melden"),
    "feedbackPlay": MessageLookupByLibrary.simpleMessage(
      "Bewertung im Play Store",
    ),
    "feedbackTelegram": MessageLookupByLibrary.simpleMessage(
      "Gruppe beitreten",
    ),
    "filter": MessageLookupByLibrary.simpleMessage("Filter"),
    "filterType": m5,
    "fontStyle": MessageLookupByLibrary.simpleMessage("Schriftart"),
    "fonts": MessageLookupByLibrary.simpleMessage("Schriftarten"),
    "forward": MessageLookupByLibrary.simpleMessage("Vorwärts"),
    "from": m6,
    "getStarted": MessageLookupByLibrary.simpleMessage("Los geht\'s"),
    "getStartedDes": m7,
    "globallyDisabled": MessageLookupByLibrary.simpleMessage(
      "Global deaktiviert",
    ),
    "goodNight": MessageLookupByLibrary.simpleMessage("Gute Nacht"),
    "gpodderLoginDes": MessageLookupByLibrary.simpleMessage(
      "Herzlichen Glückwunsch! Du  hast dein gpodder.net-Konto erfolgreich verknüpft. Tsacdop synchronisiert automatisch die Abonnements auf deinem Gerät mit deinem gpodder.net-Konto.",
    ),
    "groupExisted": MessageLookupByLibrary.simpleMessage(
      "Gruppe existiert bereits",
    ),
    "groupRemoveConfirm": MessageLookupByLibrary.simpleMessage(
      "Willst du diese Gruppe wirklich löschen? Die Podcasts werden in die Hauptgruppe verschoben.",
    ),
    "groups": m8,
    "haptics": MessageLookupByLibrary.simpleMessage("Haptisches Feedback"),
    "hapticsDes": MessageLookupByLibrary.simpleMessage(
      "Haptisches Feedback ein- und ausschalten und dessen Intensität anpassen. (Erfordert Geräteunterstützung)",
    ),
    "hideListenedSetting": MessageLookupByLibrary.simpleMessage(
      "Angehörte ausblenden",
    ),
    "homeGroupsSeeAll": MessageLookupByLibrary.simpleMessage("Alle anzeigen"),
    "homeMenuPlaylist": MessageLookupByLibrary.simpleMessage("Wiedergabeliste"),
    "homeSubMenuSortBy": MessageLookupByLibrary.simpleMessage("Sortieren nach"),
    "homeTabMenuFavotite": MessageLookupByLibrary.simpleMessage("Favoriten"),
    "homeTabMenuRecent": MessageLookupByLibrary.simpleMessage("Neueste"),
    "homeToprightMenuAbout": MessageLookupByLibrary.simpleMessage("Über"),
    "homeToprightMenuImportOMPL": MessageLookupByLibrary.simpleMessage(
      "OPML importieren",
    ),
    "homeToprightMenuRefreshAll": MessageLookupByLibrary.simpleMessage(
      "Alle aktualisieren",
    ),
    "hostedOn": m9,
    "hoursAgo": m10,
    "hoursCount": m11,
    "import": MessageLookupByLibrary.simpleMessage("Importieren"),
    "importingOpml": MessageLookupByLibrary.simpleMessage(
      "OPML-Datei importieren.",
    ),
    "interaction": MessageLookupByLibrary.simpleMessage("Interaktion"),
    "intergateWith": m12,
    "introFourthPage": MessageLookupByLibrary.simpleMessage(
      "Du kannst die Episodenkarte lange gedrückt halten, um Schnellaktionen auszuführen.",
    ),
    "introSecondPage": MessageLookupByLibrary.simpleMessage(
      "Podcast über Suche abonnieren oder OPML-Datei importieren.",
    ),
    "introThirdPage": MessageLookupByLibrary.simpleMessage(
      "Du kannst eine neue Gruppe für Podcasts erstellen.",
    ),
    "invalidName": MessageLookupByLibrary.simpleMessage(
      "Ungültiger Benutzername",
    ),
    "keepAndroidOpen": MessageLookupByLibrary.simpleMessage(
      "Google will kontrollieren, welche Apps du auf deinem Handy installieren kannst.",
    ),
    "keepAndroidOpenDes": MessageLookupByLibrary.simpleMessage(
      "Erfahre mehr und verschaffe dir Gehör auf keepandroidopen.org.",
    ),
    "lastUpdate": MessageLookupByLibrary.simpleMessage("Letzte Aktualisierung"),
    "later": MessageLookupByLibrary.simpleMessage("Später"),
    "lightMode": MessageLookupByLibrary.simpleMessage("Heller Modus"),
    "like": MessageLookupByLibrary.simpleMessage("Zu Favoriten hinzufügen"),
    "likeDate": MessageLookupByLibrary.simpleMessage("Favorisiert am"),
    "liked": MessageLookupByLibrary.simpleMessage("Favorisiert"),
    "listen": MessageLookupByLibrary.simpleMessage("Hören"),
    "listened": MessageLookupByLibrary.simpleMessage("Angehört"),
    "loadAllSelected": MessageLookupByLibrary.simpleMessage(
      "Alle ausgewählten laden",
    ),
    "loadMore": MessageLookupByLibrary.simpleMessage("Mehr laden"),
    "loading": MessageLookupByLibrary.simpleMessage("Laden"),
    "localEpisodeDescription": m13,
    "localFolder": MessageLookupByLibrary.simpleMessage("Lokaler Ordner"),
    "localFolderDescription": MessageLookupByLibrary.simpleMessage(
      "Platzhalter-Podcast, der importierte lokale Audiodateien sammelt.",
    ),
    "loggedInAs": m14,
    "login": MessageLookupByLibrary.simpleMessage("Anmelden"),
    "loginFailed": MessageLookupByLibrary.simpleMessage(
      "Anmeldung fehlgeschlagen",
    ),
    "logout": MessageLookupByLibrary.simpleMessage("Abmelden"),
    "mark": MessageLookupByLibrary.simpleMessage("Gehört"),
    "markConfirm": MessageLookupByLibrary.simpleMessage("Markieren bestätigen"),
    "markConfirmContent": MessageLookupByLibrary.simpleMessage(
      "Wirklich alle Episoden als gehört markieren?",
    ),
    "markListened": MessageLookupByLibrary.simpleMessage(
      "Als gehört markieren",
    ),
    "markNotListened": MessageLookupByLibrary.simpleMessage(
      "Als nicht gehört markieren",
    ),
    "menu": MessageLookupByLibrary.simpleMessage("Menü"),
    "menuAllPodcasts": MessageLookupByLibrary.simpleMessage("Alle Podcasts"),
    "menuMarkAllListened": MessageLookupByLibrary.simpleMessage(
      "Alle als gehört markieren",
    ),
    "menuViewRSS": MessageLookupByLibrary.simpleMessage("RSS-Feed öffnen"),
    "menuVisitSite": MessageLookupByLibrary.simpleMessage("Website besuchen"),
    "minsAgo": m15,
    "minsCount": m16,
    "mobileData": MessageLookupByLibrary.simpleMessage("Mobile Daten"),
    "monthsCount": m17,
    "moreOptions": MessageLookupByLibrary.simpleMessage("Weitere Optionen"),
    "network": MessageLookupByLibrary.simpleMessage("Netzwerk"),
    "networkErrorDNS": MessageLookupByLibrary.simpleMessage(
      "Netzwerkfehler (DNS-Problem)",
    ),
    "newGroup": MessageLookupByLibrary.simpleMessage("Neue Gruppe erstellen"),
    "newPlain": MessageLookupByLibrary.simpleMessage("Neu"),
    "newPlaylist": MessageLookupByLibrary.simpleMessage("Neue Wiedergabeliste"),
    "newestFirst": MessageLookupByLibrary.simpleMessage("Neueste zuerst"),
    "next": MessageLookupByLibrary.simpleMessage("Weiter"),
    "noEpisodesFound": MessageLookupByLibrary.simpleMessage(
      "Keine Episoden für die gewählten Filter gefunden",
    ),
    "noPodcastGroup": MessageLookupByLibrary.simpleMessage(
      "Keine Podcasts in dieser Gruppe",
    ),
    "noShownote": MessageLookupByLibrary.simpleMessage(
      "Für diese Episode sind keine Shownotes verfügbar.",
    ),
    "none": MessageLookupByLibrary.simpleMessage("Keine"),
    "notificationSubscribe": m18,
    "notificationSubscribeExisted": m19,
    "notificationSubscribing": MessageLookupByLibrary.simpleMessage(
      "Podcasts werden abonniert.",
    ),
    "notificationSuccess": m20,
    "notificationUpdate": m21,
    "notificationUpdateError": m22,
    "oldestFirst": MessageLookupByLibrary.simpleMessage("Älteste zuerst"),
    "opmlFile": MessageLookupByLibrary.simpleMessage("OPML-Datei"),
    "passwdRequired": MessageLookupByLibrary.simpleMessage(
      "Passwort erforderlich",
    ),
    "password": MessageLookupByLibrary.simpleMessage("Passwort"),
    "pause": MessageLookupByLibrary.simpleMessage("Pause"),
    "play": MessageLookupByLibrary.simpleMessage("Abspielen"),
    "playNext": MessageLookupByLibrary.simpleMessage("Als Nächstes abspielen"),
    "playNextDes": MessageLookupByLibrary.simpleMessage(
      "Episode am Anfang der Wiedergabeliste einfügen",
    ),
    "playback": MessageLookupByLibrary.simpleMessage("Wiedergabesteuerung"),
    "player": MessageLookupByLibrary.simpleMessage("Player"),
    "playerHeightMed": MessageLookupByLibrary.simpleMessage("Mittel"),
    "playerHeightShort": MessageLookupByLibrary.simpleMessage("Niedrig"),
    "playerHeightTall": MessageLookupByLibrary.simpleMessage("Hoch"),
    "playing": MessageLookupByLibrary.simpleMessage("Wird abgespielt"),
    "playlistExists": MessageLookupByLibrary.simpleMessage(
      "Wiedergabeliste existiert bereits",
    ),
    "playlistNameEmpty": MessageLookupByLibrary.simpleMessage(
      "Name der Wiedergabeliste ist leer",
    ),
    "playlists": MessageLookupByLibrary.simpleMessage("Wiedergabelisten"),
    "plugins": MessageLookupByLibrary.simpleMessage("Plugins"),
    "podcast": m23,
    "podcastList": MessageLookupByLibrary.simpleMessage("Podcast-Liste"),
    "podcastSubscribed": MessageLookupByLibrary.simpleMessage(
      "Podcast abonniert",
    ),
    "popupMenuDownloadDes": MessageLookupByLibrary.simpleMessage(
      "Episode herunterladen",
    ),
    "popupMenuLaterDes": MessageLookupByLibrary.simpleMessage(
      "Episode zur Wiedergabeliste hinzufügen",
    ),
    "popupMenuLikeDes": MessageLookupByLibrary.simpleMessage(
      "Episode zu Favoriten hinzufügen",
    ),
    "popupMenuMarkDes": MessageLookupByLibrary.simpleMessage(
      "Episode als gehört markieren",
    ),
    "popupMenuPlayDes": MessageLookupByLibrary.simpleMessage(
      "Episode abspielen",
    ),
    "privacyPolicy": MessageLookupByLibrary.simpleMessage(
      "Datenschutzerklärung",
    ),
    "publishDate": MessageLookupByLibrary.simpleMessage(
      "Veröffentlichungsdatum",
    ),
    "published": m24,
    "publishedDaily": MessageLookupByLibrary.simpleMessage("Erscheint täglich"),
    "publishedMonthly": MessageLookupByLibrary.simpleMessage(
      "Erscheint monatlich",
    ),
    "publishedWeekly": MessageLookupByLibrary.simpleMessage(
      "Erscheint wöchentlich",
    ),
    "publishedYearly": MessageLookupByLibrary.simpleMessage(
      "Erscheint jährlich",
    ),
    "queue": MessageLookupByLibrary.simpleMessage("Warteschlange"),
    "random": MessageLookupByLibrary.simpleMessage("Zufällig"),
    "recoverSubscribe": MessageLookupByLibrary.simpleMessage(
      "Abonnement wiederherstellen",
    ),
    "refresh": MessageLookupByLibrary.simpleMessage("Aktualisieren"),
    "remove": MessageLookupByLibrary.simpleMessage("Entfernen"),
    "removeConfirm": MessageLookupByLibrary.simpleMessage(
      "Entfernen bestätigen",
    ),
    "removeDownload": MessageLookupByLibrary.simpleMessage(
      "Download entfernen",
    ),
    "removePodcastDes": MessageLookupByLibrary.simpleMessage(
      "Möchtest du das Abonnement wirklich beenden?",
    ),
    "removedAt": m25,
    "restartAppForEffect": MessageLookupByLibrary.simpleMessage(
      "Starte die App neu, damit die Änderungen wirksam werden.",
    ),
    "save": MessageLookupByLibrary.simpleMessage("Speichern"),
    "search": MessageLookupByLibrary.simpleMessage("Suchen"),
    "searchEngine": MessageLookupByLibrary.simpleMessage("Suchmaschine"),
    "searchEpisode": MessageLookupByLibrary.simpleMessage("Episode suchen"),
    "searchHelper": MessageLookupByLibrary.simpleMessage(
      "Gib den Podcast-Namen, Stichwörter oder eine Feed-URL ein.",
    ),
    "searchInstructions": MessageLookupByLibrary.simpleMessage(
      "Gib eine RSS-Feed-URL ein oder suche nach einem Podcast und öffne dessen RSS-Feed, um ihn zu abonnieren.",
    ),
    "searchInvalidRss": MessageLookupByLibrary.simpleMessage(
      "Ungültiger RSS-Link",
    ),
    "searchPodcast": MessageLookupByLibrary.simpleMessage(
      "Nach Podcasts suchen",
    ),
    "searchWeb": MessageLookupByLibrary.simpleMessage("Websuche"),
    "secCount": m26,
    "secondsAgo": m27,
    "selectMode": MessageLookupByLibrary.simpleMessage("Auswahlmodus"),
    "selected": m28,
    "settingStorage": MessageLookupByLibrary.simpleMessage("Speicher"),
    "settings": MessageLookupByLibrary.simpleMessage("Einstellungen"),
    "settingsAppIntro": MessageLookupByLibrary.simpleMessage("App-Einführung"),
    "settingsAppearance": MessageLookupByLibrary.simpleMessage(
      "Erscheinungsbild",
    ),
    "settingsAppearanceDes": MessageLookupByLibrary.simpleMessage(
      "Farben und Designs",
    ),
    "settingsAudioCache": MessageLookupByLibrary.simpleMessage("Audio-Cache"),
    "settingsAudioCacheDes": MessageLookupByLibrary.simpleMessage(
      "Maximale Größe des Audio-Caches",
    ),
    "settingsAutoDelete": MessageLookupByLibrary.simpleMessage(
      "Automatisches Löschen",
    ),
    "settingsAutoDeleteAfterPlayed": MessageLookupByLibrary.simpleMessage(
      "Abgespielte Downloads löschen",
    ),
    "settingsAutoDeleteAfterTime": MessageLookupByLibrary.simpleMessage(
      "Alte Downloads löschen",
    ),
    "settingsAutoDeleteAfterTimeDes": MessageLookupByLibrary.simpleMessage(
      "Downloads löschen, die älter sind als...",
    ),
    "settingsAutoDeleteDes": MessageLookupByLibrary.simpleMessage(
      "Löschungen erfolgen beim App-Start und beim Synchronisieren.",
    ),
    "settingsAutoDeleteOldestIfTotalAbove":
        MessageLookupByLibrary.simpleMessage(
          "Speicherplatz für Downloads begrenzen",
        ),
    "settingsAutoDeleteOldestIfTotalAboveDes": MessageLookupByLibrary.simpleMessage(
      "Wenn die Gesamtgröße der Audio-Downloads diesen Wert überschreitet, werden die ältesten Downloads gelöscht.",
    ),
    "settingsAutoDownload": MessageLookupByLibrary.simpleMessage(
      "Globaler automatischer Download",
    ),
    "settingsAutoDownloadDes": MessageLookupByLibrary.simpleMessage(
      "Als neu markierte Episoden nach dem Synchronisieren herunterladen, wenn für den Podcast der automatische Download aktiviert ist.",
    ),
    "settingsAutoDownloadNewPodcast": MessageLookupByLibrary.simpleMessage(
      "Automatischer Download als Standard",
    ),
    "settingsAutoDownloadNewPodcastDes": MessageLookupByLibrary.simpleMessage(
      "Einstellung für den automatischen Download bei neu abonnierten Podcasts.",
    ),
    "settingsAutoPlayDes": MessageLookupByLibrary.simpleMessage(
      "Am Ende einer Episode automatisch die nächste abspielen.",
    ),
    "settingsAutoSync": MessageLookupByLibrary.simpleMessage(
      "Automatische Synchronisierung",
    ),
    "settingsAutoSyncDes": MessageLookupByLibrary.simpleMessage(
      "Alle Podcasts regelmäßig im Hintergrund aktualisieren, um die neuesten Episoden zu erhalten.",
    ),
    "settingsBackup": MessageLookupByLibrary.simpleMessage("Sicherung"),
    "settingsBackupCategories": MessageLookupByLibrary.simpleMessage(
      "Kategorien",
    ),
    "settingsBackupDatabase": MessageLookupByLibrary.simpleMessage("Datenbank"),
    "settingsBackupDatabaseBackupFile": MessageLookupByLibrary.simpleMessage(
      "Datenbankdatei",
    ),
    "settingsBackupDatabaseBackupFileDes": MessageLookupByLibrary.simpleMessage(
      "App-Daten exportieren, importieren und zurücksetzen.",
    ),
    "settingsBackupDatabaseCategoriesDes": MessageLookupByLibrary.simpleMessage(
      "Datenbankkategorien zum Exportieren, Importieren oder Zurücksetzen.",
    ),
    "settingsBackupDatabaseHistory": MessageLookupByLibrary.simpleMessage(
      "Wiedergabe- und Abonnementverlauf",
    ),
    "settingsBackupDatabasePlaylists": MessageLookupByLibrary.simpleMessage(
      "Wiedergabelisten",
    ),
    "settingsBackupDatabasePodcasts": MessageLookupByLibrary.simpleMessage(
      "Podcasts, Episoden und Gruppen",
    ),
    "settingsBackupDes": MessageLookupByLibrary.simpleMessage(
      "Sicherung, Wiederherstellung oder Reset",
    ),
    "settingsBackupFile": MessageLookupByLibrary.simpleMessage(
      "Sicherungsdatei der Einstellungen",
    ),
    "settingsBackupOPMLCategoriesGroupedPodcasts":
        MessageLookupByLibrary.simpleMessage("Gruppierte Podcasts"),
    "settingsBackupOPMLCategoriesGroupedPodcastsDes":
        MessageLookupByLibrary.simpleMessage(
          "Gruppen werden von den meisten Playern nicht unterstützt und können dazu führen, dass Podcasts beim Import mehrfach erscheinen.",
        ),
    "settingsBackupOPMLCategoriesPlainPodcasts":
        MessageLookupByLibrary.simpleMessage("Podcasts"),
    "settingsBackupPassword": MessageLookupByLibrary.simpleMessage(
      "Sicherungspasswort",
    ),
    "settingsBackupPasswordDes": MessageLookupByLibrary.simpleMessage(
      "Optionales Passwort, um die Sicherung beim Export zu verschlüsseln oder beim Import zu entschlüsseln.",
    ),
    "settingsColors": MessageLookupByLibrary.simpleMessage("Farben"),
    "settingsDefaultFilterAndroidAutoDes": MessageLookupByLibrary.simpleMessage(
      "Filter für die in Android Auto sichtbare Bibliothek. Nur die ersten 108 Einträge werden angezeigt.",
    ),
    "settingsDefaultFilters": MessageLookupByLibrary.simpleMessage(
      "Standardfilter",
    ),
    "settingsDefaultGrid": MessageLookupByLibrary.simpleMessage(
      "Standard-Rasteransicht",
    ),
    "settingsDownloadPosition": MessageLookupByLibrary.simpleMessage(
      "Speicherort für Downloads",
    ),
    "settingsDownloadPositionDes": MessageLookupByLibrary.simpleMessage(
      "Ordner für neue Downloads:",
    ),
    "settingsDownloads": MessageLookupByLibrary.simpleMessage("Downloads"),
    "settingsEpisodeManagement": MessageLookupByLibrary.simpleMessage(
      "Episodenverwaltung",
    ),
    "settingsExportDes": MessageLookupByLibrary.simpleMessage(
      "App-Einstellungen exportieren, importieren und zurücksetzen.",
    ),
    "settingsFastForwardSec": MessageLookupByLibrary.simpleMessage(
      "Sekunden beim Vorspulen",
    ),
    "settingsFastForwardSecDes": MessageLookupByLibrary.simpleMessage(
      "Sekunden beim Vorspulen im Player ändern",
    ),
    "settingsFeedback": MessageLookupByLibrary.simpleMessage("Feedback"),
    "settingsGeneral": MessageLookupByLibrary.simpleMessage("Allgemein"),
    "settingsHistory": MessageLookupByLibrary.simpleMessage("Verlauf"),
    "settingsHistoryDes": MessageLookupByLibrary.simpleMessage("Hördaten"),
    "settingsHomeTabAdd": MessageLookupByLibrary.simpleMessage(
      "Neuen Tab hinzufügen",
    ),
    "settingsHomeTabName": MessageLookupByLibrary.simpleMessage("Tab-Name"),
    "settingsHomeTabNew": MessageLookupByLibrary.simpleMessage("Neuer Tab"),
    "settingsHomeTabs": MessageLookupByLibrary.simpleMessage(
      "Tabs der Startseite",
    ),
    "settingsInfo": MessageLookupByLibrary.simpleMessage("Info"),
    "settingsInterface": MessageLookupByLibrary.simpleMessage("Oberfläche"),
    "settingsLanguage": MessageLookupByLibrary.simpleMessage("Sprache"),
    "settingsLegacy": MessageLookupByLibrary.simpleMessage(
      "Einstellungen (Legacy)",
    ),
    "settingsLibraries": MessageLookupByLibrary.simpleMessage("Bibliotheken"),
    "settingsLibrariesDes": MessageLookupByLibrary.simpleMessage(
      "In dieser App verwendete Open-Source-Bibliotheken",
    ),
    "settingsLookAndFeel": MessageLookupByLibrary.simpleMessage(
      "Aussehen und Haptik",
    ),
    "settingsManageDownload": MessageLookupByLibrary.simpleMessage(
      "Downloads verwalten",
    ),
    "settingsManageDownloadDes": MessageLookupByLibrary.simpleMessage(
      "Heruntergeladene Audiodateien verwalten",
    ),
    "settingsMarkListenedSkip": MessageLookupByLibrary.simpleMessage(
      "Übersprungene als gehört markieren",
    ),
    "settingsMarkListenedSkipDes": MessageLookupByLibrary.simpleMessage(
      "Episode automatisch als angehört markieren, wenn zum nächsten Titel gesprungen wurde",
    ),
    "settingsMenuAutoPlay": MessageLookupByLibrary.simpleMessage(
      "Nächste automatisch abspielen",
    ),
    "settingsNetworkCellular": MessageLookupByLibrary.simpleMessage(
      "Vor Nutzung mobiler Daten fragen",
    ),
    "settingsNetworkCellularDes": MessageLookupByLibrary.simpleMessage(
      "Bestätigung anfordern, wenn Episoden über mobile Daten heruntergeladen werden",
    ),
    "settingsNewEpisodes": MessageLookupByLibrary.simpleMessage(
      "Neue Episoden",
    ),
    "settingsNewEpisodesDes": MessageLookupByLibrary.simpleMessage(
      "Kriterien für neue Episoden.",
    ),
    "settingsNewEpisodesMark": MessageLookupByLibrary.simpleMessage(
      "Neue Episoden markieren",
    ),
    "settingsNewEpisodesMarkAge": MessageLookupByLibrary.simpleMessage(
      "Höchstalter",
    ),
    "settingsNewEpisodesMarkAgeDes": MessageLookupByLibrary.simpleMessage(
      "Veröffentlichung liegt höchstens so lange zurück:",
    ),
    "settingsNewEpisodesMarkDuplicate": MessageLookupByLibrary.simpleMessage(
      "Duplikat",
    ),
    "settingsNewEpisodesMarkDuplicateDes": MessageLookupByLibrary.simpleMessage(
      "Doppelte Episodenversionen können als neu markiert werden.",
    ),
    "settingsNewEpisodesMarkNewPodcast": MessageLookupByLibrary.simpleMessage(
      "Neuer Podcast",
    ),
    "settingsNewEpisodesMarkNewPodcastDes": MessageLookupByLibrary.simpleMessage(
      "Episoden können beim ersten Abonnieren eines Podcasts als neu markiert werden.",
    ),
    "settingsNewEpisodesMarkUnseenDes": MessageLookupByLibrary.simpleMessage(
      "Episode war vor dem Synchronisieren nicht in der Datenbank.",
    ),
    "settingsNewEpisodesUnmark": MessageLookupByLibrary.simpleMessage(
      "Markierung neuer Episoden entfernen",
    ),
    "settingsNewEpisodesUnmarkAge": MessageLookupByLibrary.simpleMessage(
      "Mindestalter",
    ),
    "settingsNewEpisodesUnmarkAgeDes": MessageLookupByLibrary.simpleMessage(
      "Veröffentlichung liegt mindestens so lange zurück:",
    ),
    "settingsNewEpisodesUnmarkInteracted": MessageLookupByLibrary.simpleMessage(
      "Angesehen",
    ),
    "settingsNewEpisodesUnmarkInteractedDes":
        MessageLookupByLibrary.simpleMessage(
          "Episodendetails wurden geöffnet oder Episode wurde ausgewählt.",
        ),
    "settingsNewEpisodesUnmarkPlayed": MessageLookupByLibrary.simpleMessage(
      "Abgespielt",
    ),
    "settingsNewEpisodesUnmarkPlayedDes": MessageLookupByLibrary.simpleMessage(
      "Episode wurde abgespielt.",
    ),
    "settingsNewEpisodesUnmarkWaitSync": MessageLookupByLibrary.simpleMessage(
      "Bis zur nächsten Synchronisierung warten",
    ),
    "settingsNewEpisodesUnmarkWaitSyncDes":
        MessageLookupByLibrary.simpleMessage(
          "„Neu“-Markierungen nur beim Synchronisieren entfernen.",
        ),
    "settingsPauseDownloadOnForbiddenConnected":
        MessageLookupByLibrary.simpleMessage(
          "Downloads je nach Verbindung pausieren und fortsetzen",
        ),
    "settingsPlayback": MessageLookupByLibrary.simpleMessage("Wiedergabe"),
    "settingsPlaybackDes": MessageLookupByLibrary.simpleMessage(
      "Wiedergabeverhalten",
    ),
    "settingsPlayerState": MessageLookupByLibrary.simpleMessage(
      "Status des Audio-Players",
    ),
    "settingsPopupMenu": MessageLookupByLibrary.simpleMessage(
      "Popup-Menü für Episoden",
    ),
    "settingsPopupMenuDes": MessageLookupByLibrary.simpleMessage(
      "Popup-Menü von Episoden anpassen",
    ),
    "settingsRequirements": MessageLookupByLibrary.simpleMessage("Bedingungen"),
    "settingsRequirementsAll": MessageLookupByLibrary.simpleMessage("Alle"),
    "settingsRequirementsAny": MessageLookupByLibrary.simpleMessage(
      "Mind. eine",
    ),
    "settingsReset": MessageLookupByLibrary.simpleMessage("Zurücksetzen"),
    "settingsSTWaitEpisodeEnd": MessageLookupByLibrary.simpleMessage(
      "Bis zum Ende abspielen",
    ),
    "settingsSyncing": MessageLookupByLibrary.simpleMessage("Synchronisierung"),
    "settingsSyncingDes": MessageLookupByLibrary.simpleMessage(
      "Podcasts im Hintergrund aktualisieren",
    ),
    "settingsSyncingInterval": MessageLookupByLibrary.simpleMessage(
      "Synchronisierungsintervall",
    ),
    "settingsTapToOpenPopupMenu": MessageLookupByLibrary.simpleMessage(
      "Popup-Menü durch Tippen öffnen",
    ),
    "settingsTheme": MessageLookupByLibrary.simpleMessage("Design"),
    "settingsTrueBlack": MessageLookupByLibrary.simpleMessage("Echtes Schwarz"),
    "settingsTrueBlackDes": MessageLookupByLibrary.simpleMessage(
      "Schwarze Flächen im dunklen Design",
    ),
    "settingsUseSystemAccentColor": MessageLookupByLibrary.simpleMessage(
      "System-Akzentfarbe verwenden",
    ),
    "share": MessageLookupByLibrary.simpleMessage("Teilen"),
    "showNotesFonts": MessageLookupByLibrary.simpleMessage(
      "Schriftart der Shownotes",
    ),
    "size": MessageLookupByLibrary.simpleMessage("Größe"),
    "skipSecondsAtEnd": MessageLookupByLibrary.simpleMessage(
      "Sekunden am Ende überspringen",
    ),
    "skipSecondsAtStart": MessageLookupByLibrary.simpleMessage(
      "Sekunden am Anfang überspringen",
    ),
    "skipSilence": MessageLookupByLibrary.simpleMessage("Stille überspringen"),
    "skipToNext": MessageLookupByLibrary.simpleMessage("Zum Nächsten springen"),
    "skipToPrevious": MessageLookupByLibrary.simpleMessage(
      "Zum Vorherigen springen",
    ),
    "sleepTimerCancel": MessageLookupByLibrary.simpleMessage("Timer abbrechen"),
    "sleepTimerExpireAt": MessageLookupByLibrary.simpleMessage("Endet um"),
    "sleepTimerStart": MessageLookupByLibrary.simpleMessage("Timer starten"),
    "sleepTimerWait": MessageLookupByLibrary.simpleMessage(
      "Warten auf das Ende der Episode",
    ),
    "sortBy": MessageLookupByLibrary.simpleMessage("Sortieren nach"),
    "sortOrder": MessageLookupByLibrary.simpleMessage("Sortierreihenfolge"),
    "stop": MessageLookupByLibrary.simpleMessage("Stopp"),
    "subscribe": MessageLookupByLibrary.simpleMessage("Abonnieren"),
    "subscribeExportDes": MessageLookupByLibrary.simpleMessage(
      "OPML-Datei aller Podcasts exportieren",
    ),
    "subscribed": MessageLookupByLibrary.simpleMessage("Abonniert"),
    "suggestName": MessageLookupByLibrary.simpleMessage(
      "Schlage einen neuen Namen für Tsacdop-Fork vor!",
    ),
    "sync": MessageLookupByLibrary.simpleMessage("Synchronisieren"),
    "syncFinished": MessageLookupByLibrary.simpleMessage(
      "Synchronisierung abgeschlossen",
    ),
    "syncNow": MessageLookupByLibrary.simpleMessage("Jetzt synchronisieren"),
    "syncStarted": MessageLookupByLibrary.simpleMessage(
      "Synchronisierung gestartet",
    ),
    "systemDefault": MessageLookupByLibrary.simpleMessage("Systemstandard"),
    "timeLastPlayed": m29,
  };
}
