import 'package:pulumi/pulumi.dart' as pulumi;

/// State of the update as it relates to this stamp.
enum State(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueHasPrerequisite("HasPrerequisite"),
  valueObsolete("Obsolete"),
  valueReady("Ready"),
  valueNotApplicableBecauseAnotherUpdateIsInProgress(
    "NotApplicableBecauseAnotherUpdateIsInProgress",
  ),
  valuePreparing("Preparing"),
  valueInstalling("Installing"),
  valueInstalled("Installed"),
  valuePreparationFailed("PreparationFailed"),
  valueInstallationFailed("InstallationFailed"),
  valueInvalid("Invalid"),
  valueRecalled("Recalled"),
  valueDownloading("Downloading"),
  valueDownloadFailed("DownloadFailed"),
  valueHealthChecking("HealthChecking"),
  valueHealthCheckFailed("HealthCheckFailed"),
  valueReadyToInstall("ReadyToInstall"),
  valueScanInProgress("ScanInProgress"),
  valueScanFailed("ScanFailed"),
  valueAdditionalContentRequired("AdditionalContentRequired");

  static State fromValue(String value) => switch (value) {
    "HasPrerequisite" => .valueHasPrerequisite,
    "Obsolete" => .valueObsolete,
    "Ready" => .valueReady,
    "NotApplicableBecauseAnotherUpdateIsInProgress" =>
      .valueNotApplicableBecauseAnotherUpdateIsInProgress,
    "Preparing" => .valuePreparing,
    "Installing" => .valueInstalling,
    "Installed" => .valueInstalled,
    "PreparationFailed" => .valuePreparationFailed,
    "InstallationFailed" => .valueInstallationFailed,
    "Invalid" => .valueInvalid,
    "Recalled" => .valueRecalled,
    "Downloading" => .valueDownloading,
    "DownloadFailed" => .valueDownloadFailed,
    "HealthChecking" => .valueHealthChecking,
    "HealthCheckFailed" => .valueHealthCheckFailed,
    "ReadyToInstall" => .valueReadyToInstall,
    "ScanInProgress" => .valueScanInProgress,
    "ScanFailed" => .valueScanFailed,
    "AdditionalContentRequired" => .valueAdditionalContentRequired,
    _ => throw ArgumentError('Unknown State value: $value'),
  };
}
