// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAndroidMAMPolicyByName.
class GetAndroidMAMPolicyByNameResult {
  final String? accessRecheckOfflineTimeout;
  final String? accessRecheckOnlineTimeout;
  final String? appSharingFromLevel;
  final String? appSharingToLevel;
  final String? authentication;

  /// The Azure API version of the resource.
  final String? azureApiVersion;
  final String? clipboardSharingLevel;
  final String? dataBackup;
  final String? description;
  final String? deviceCompliance;
  final String? fileEncryption;
  final String? fileSharingSaveAs;
  final String? friendlyName;
  final String? groupStatus;

  /// Resource Id
  final String? id;
  final String? lastModifiedTime;

  /// Resource Location
  final String? location;
  final String? managedBrowser;

  /// Resource name
  final String? name;
  final int? numOfApps;
  final String? offlineWipeTimeout;
  final String? pin;
  final int? pinNumRetry;
  final String? screenCapture;

  /// Resource Tags
  final Map<String, String>? tags;

  /// Resource type
  final String? type;

  /// Creates a new [GetAndroidMAMPolicyByNameResult].
  /// [accessRecheckOfflineTimeout] Optional.
  /// [accessRecheckOnlineTimeout] Optional.
  /// [appSharingFromLevel] Optional.
  /// [appSharingToLevel] Optional.
  /// [authentication] Optional.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [clipboardSharingLevel] Optional.
  /// [dataBackup] Optional.
  /// [description] Optional.
  /// [deviceCompliance] Optional.
  /// [fileEncryption] Optional.
  /// [fileSharingSaveAs] Optional.
  /// [friendlyName] Optional.
  /// [groupStatus] Optional.
  /// [id] Resource Id
  /// [lastModifiedTime] Optional.
  /// [location] Resource Location
  /// [managedBrowser] Optional.
  /// [name] Resource name
  /// [numOfApps] Optional.
  /// [offlineWipeTimeout] Optional.
  /// [pin] Optional.
  /// [pinNumRetry] Optional.
  /// [screenCapture] Optional.
  /// [tags] Resource Tags
  /// [type] Resource type
  new({
    this.accessRecheckOfflineTimeout,
    this.accessRecheckOnlineTimeout,
    String? appSharingFromLevel,
    String? appSharingToLevel,
    String? authentication,
    this.azureApiVersion,
    String? clipboardSharingLevel,
    String? dataBackup,
    this.description,
    String? deviceCompliance,
    String? fileEncryption,
    String? fileSharingSaveAs,
    this.friendlyName,
    String? groupStatus,
    this.id,
    this.lastModifiedTime,
    this.location,
    String? managedBrowser,
    this.name,
    this.numOfApps,
    this.offlineWipeTimeout,
    String? pin,
    this.pinNumRetry,
    String? screenCapture,
    this.tags,
    this.type,
  }) : appSharingFromLevel = appSharingFromLevel ?? 'none',
       appSharingToLevel = appSharingToLevel ?? 'none',
       authentication = authentication ?? 'required',
       clipboardSharingLevel = clipboardSharingLevel ?? 'blocked',
       dataBackup = dataBackup ?? 'allow',
       deviceCompliance = deviceCompliance ?? 'enable',
       fileEncryption = fileEncryption ?? 'required',
       fileSharingSaveAs = fileSharingSaveAs ?? 'allow',
       groupStatus = groupStatus ?? 'notTargeted',
       managedBrowser = managedBrowser ?? 'required',
       pin = pin ?? 'required',
       screenCapture = screenCapture ?? 'allow';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRecheckOfflineTimeout': ?accessRecheckOfflineTimeout,
      'accessRecheckOnlineTimeout': ?accessRecheckOnlineTimeout,
      'appSharingFromLevel': ?appSharingFromLevel,
      'appSharingToLevel': ?appSharingToLevel,
      'authentication': ?authentication,
      'azureApiVersion': ?azureApiVersion,
      'clipboardSharingLevel': ?clipboardSharingLevel,
      'dataBackup': ?dataBackup,
      'description': ?description,
      'deviceCompliance': ?deviceCompliance,
      'fileEncryption': ?fileEncryption,
      'fileSharingSaveAs': ?fileSharingSaveAs,
      'friendlyName': ?friendlyName,
      'groupStatus': ?groupStatus,
      'id': ?id,
      'lastModifiedTime': ?lastModifiedTime,
      'location': ?location,
      'managedBrowser': ?managedBrowser,
      'name': ?name,
      'numOfApps': ?numOfApps,
      'offlineWipeTimeout': ?offlineWipeTimeout,
      'pin': ?pin,
      'pinNumRetry': ?pinNumRetry,
      'screenCapture': ?screenCapture,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRecheckOfflineTimeout: pulumi.decodeOptional(
        map['accessRecheckOfflineTimeout'],
        pulumi.decodeString,
      ),
      accessRecheckOnlineTimeout: pulumi.decodeOptional(
        map['accessRecheckOnlineTimeout'],
        pulumi.decodeString,
      ),
      appSharingFromLevel: pulumi.decodeOptional(
        map['appSharingFromLevel'],
        pulumi.decodeString,
      ),
      appSharingToLevel: pulumi.decodeOptional(
        map['appSharingToLevel'],
        pulumi.decodeString,
      ),
      authentication: pulumi.decodeOptional(
        map['authentication'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      clipboardSharingLevel: pulumi.decodeOptional(
        map['clipboardSharingLevel'],
        pulumi.decodeString,
      ),
      dataBackup: pulumi.decodeOptional(map['dataBackup'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      deviceCompliance: pulumi.decodeOptional(
        map['deviceCompliance'],
        pulumi.decodeString,
      ),
      fileEncryption: pulumi.decodeOptional(
        map['fileEncryption'],
        pulumi.decodeString,
      ),
      fileSharingSaveAs: pulumi.decodeOptional(
        map['fileSharingSaveAs'],
        pulumi.decodeString,
      ),
      friendlyName: pulumi.decodeOptional(
        map['friendlyName'],
        pulumi.decodeString,
      ),
      groupStatus: pulumi.decodeOptional(
        map['groupStatus'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastModifiedTime: pulumi.decodeOptional(
        map['lastModifiedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedBrowser: pulumi.decodeOptional(
        map['managedBrowser'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numOfApps: pulumi.decodeOptional(map['numOfApps'], pulumi.decodeInt),
      offlineWipeTimeout: pulumi.decodeOptional(
        map['offlineWipeTimeout'],
        pulumi.decodeString,
      ),
      pin: pulumi.decodeOptional(map['pin'], pulumi.decodeString),
      pinNumRetry: pulumi.decodeOptional(map['pinNumRetry'], pulumi.decodeInt),
      screenCapture: pulumi.decodeOptional(
        map['screenCapture'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
