// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_intune_io_mampolicy_by_name_args_doc}
/// The set of arguments for IoMAMPolicyByName.
/// {@endtemplate}
/// {@macro pulumi_intune_io_mampolicy_by_name_args_doc}
class IoMAMPolicyByNameArgs {
  final pulumi.Input<String?>? accessRecheckOfflineTimeout;
  final pulumi.Input<String?>? accessRecheckOnlineTimeout;
  final pulumi.Input<String?>? appSharingFromLevel;
  final pulumi.Input<String?>? appSharingToLevel;
  final pulumi.Input<String?>? authentication;
  final pulumi.Input<String?>? clipboardSharingLevel;
  final pulumi.Input<String?>? dataBackup;
  final pulumi.Input<String?>? description;
  final pulumi.Input<String?>? deviceCompliance;
  final pulumi.Input<String?>? fileEncryptionLevel;
  final pulumi.Input<String?>? fileSharingSaveAs;
  final pulumi.Input<String> friendlyName;

  /// Location hostName for the tenant
  final pulumi.Input<String> hostName;

  /// Resource Location
  final pulumi.Input<String?>? location;
  final pulumi.Input<String?>? managedBrowser;
  final pulumi.Input<String?>? offlineWipeTimeout;
  final pulumi.Input<String?>? pin;
  final pulumi.Input<int?>? pinNumRetry;

  /// Unique name for the policy
  final pulumi.Input<String?>? policyName;

  /// Resource Tags
  final pulumi.Input<Map<String, String>?>? tags;
  final pulumi.Input<String?>? touchId;

  /// Creates a new [IoMAMPolicyByNameArgs].
  /// [accessRecheckOfflineTimeout] Optional.
  /// [accessRecheckOnlineTimeout] Optional.
  /// [appSharingFromLevel] Optional.
  /// [appSharingToLevel] Optional.
  /// [authentication] Optional.
  /// [clipboardSharingLevel] Optional.
  /// [dataBackup] Optional.
  /// [description] Optional.
  /// [deviceCompliance] Optional.
  /// [fileEncryptionLevel] Optional.
  /// [fileSharingSaveAs] Optional.
  /// [friendlyName] Required.
  /// [hostName] Location hostName for the tenant
  /// [location] Resource Location
  /// [managedBrowser] Optional.
  /// [offlineWipeTimeout] Optional.
  /// [pin] Optional.
  /// [pinNumRetry] Optional.
  /// [policyName] Unique name for the policy
  /// [tags] Resource Tags
  /// [touchId] Optional.
  new({
    this.accessRecheckOfflineTimeout,
    this.accessRecheckOnlineTimeout,
    pulumi.Input<String?>? appSharingFromLevel,
    pulumi.Input<String?>? appSharingToLevel,
    pulumi.Input<String?>? authentication,
    pulumi.Input<String?>? clipboardSharingLevel,
    pulumi.Input<String?>? dataBackup,
    this.description,
    pulumi.Input<String?>? deviceCompliance,
    pulumi.Input<String?>? fileEncryptionLevel,
    pulumi.Input<String?>? fileSharingSaveAs,
    required this.friendlyName,
    required this.hostName,
    this.location,
    pulumi.Input<String?>? managedBrowser,
    this.offlineWipeTimeout,
    pulumi.Input<String?>? pin,
    this.pinNumRetry,
    this.policyName,
    this.tags,
    pulumi.Input<String?>? touchId,
  }) : appSharingFromLevel =
           appSharingFromLevel ?? pulumi.Input.fromValue('none'),
       appSharingToLevel = appSharingToLevel ?? pulumi.Input.fromValue('none'),
       authentication = authentication ?? pulumi.Input.fromValue('required'),
       clipboardSharingLevel =
           clipboardSharingLevel ?? pulumi.Input.fromValue('blocked'),
       dataBackup = dataBackup ?? pulumi.Input.fromValue('allow'),
       deviceCompliance = deviceCompliance ?? pulumi.Input.fromValue('enable'),
       fileEncryptionLevel =
           fileEncryptionLevel ?? pulumi.Input.fromValue('deviceLocked'),
       fileSharingSaveAs = fileSharingSaveAs ?? pulumi.Input.fromValue('allow'),
       managedBrowser = managedBrowser ?? pulumi.Input.fromValue('required'),
       pin = pin ?? pulumi.Input.fromValue('required'),
       touchId = touchId ?? pulumi.Input.fromValue('enable');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRecheckOfflineTimeout': ?accessRecheckOfflineTimeout,
      'accessRecheckOnlineTimeout': ?accessRecheckOnlineTimeout,
      'appSharingFromLevel': ?appSharingFromLevel,
      'appSharingToLevel': ?appSharingToLevel,
      'authentication': ?authentication,
      'clipboardSharingLevel': ?clipboardSharingLevel,
      'dataBackup': ?dataBackup,
      'description': ?description,
      'deviceCompliance': ?deviceCompliance,
      'fileEncryptionLevel': ?fileEncryptionLevel,
      'fileSharingSaveAs': ?fileSharingSaveAs,
      'friendlyName': friendlyName,
      'hostName': hostName,
      'location': ?location,
      'managedBrowser': ?managedBrowser,
      'offlineWipeTimeout': ?offlineWipeTimeout,
      'pin': ?pin,
      'pinNumRetry': ?pinNumRetry,
      'policyName': ?policyName,
      'tags': ?tags,
      'touchId': ?touchId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRecheckOfflineTimeout: pulumi.decodeOptionalInput(
        map['accessRecheckOfflineTimeout'],
        pulumi.decodeString,
      ),
      accessRecheckOnlineTimeout: pulumi.decodeOptionalInput(
        map['accessRecheckOnlineTimeout'],
        pulumi.decodeString,
      ),
      appSharingFromLevel: pulumi.decodeOptionalInput(
        map['appSharingFromLevel'],
        pulumi.decodeString,
      ),
      appSharingToLevel: pulumi.decodeOptionalInput(
        map['appSharingToLevel'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptionalInput(
        map['authentication'],
        pulumi.decodeString,
      ),
      clipboardSharingLevel: pulumi.decodeOptionalInput(
        map['clipboardSharingLevel'],
        pulumi.decodeString,
      ),
      dataBackup: pulumi.decodeOptionalInput(
        map['dataBackup'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceCompliance: pulumi.decodeOptionalInput(
        map['deviceCompliance'],
        pulumi.decodeString,
      ),
      fileEncryptionLevel: pulumi.decodeOptionalInput(
        map['fileEncryptionLevel'],
        pulumi.decodeString,
      ),
      fileSharingSaveAs: pulumi.decodeOptionalInput(
        map['fileSharingSaveAs'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeInput(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBrowser: pulumi.decodeOptionalInput(
        map['managedBrowser'],
        pulumi.decodeString,
      ),
      offlineWipeTimeout: pulumi.decodeOptionalInput(
        map['offlineWipeTimeout'],
        pulumi.decodeString,
      ),
      pin: pulumi.decodeOptionalInput(map['pin'], pulumi.decodeString),
      pinNumRetry: pulumi.decodeOptionalInput(
        map['pinNumRetry'],
        pulumi.decodeInt,
      ),
      policyName: pulumi.decodeOptionalInput(
        map['policyName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      touchId: pulumi.decodeOptionalInput(map['touchId'], pulumi.decodeString),
    );
  }
}
