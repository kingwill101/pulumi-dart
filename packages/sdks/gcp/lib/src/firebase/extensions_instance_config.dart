// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExtensionsInstanceConfig({
  /// List of extension events selected by consumer that extension is allowed to
  /// emit, identified by their types.
  final pulumi.Input<List<String>?>? allowedEventTypes,

  /// (Output)
  /// The time at which the Extension Instance Config was created.
  final pulumi.Input<String?>? createTime,

  /// Fully qualified Eventarc resource name that consumers should use for event triggers.
  final pulumi.Input<String?>? eventarcChannel,

  /// The ref of the Extension from the Registry (e.g. publisher-id/awesome-extension)
  required final pulumi.Input<String> extensionRef,

  /// The version of the Extension from the Registry (e.g. 1.0.3). If left blank, latest is assumed.
  final pulumi.Input<String?>? extensionVersion,

  /// (Output)
  /// The unique identifier for this configuration.
  final pulumi.Input<String?>? name,

  /// Environment variables that may be configured for the Extension
  required final pulumi.Input<Map<String, String>> params,

  /// (Output)
  /// Postinstall instructions to be shown for this Extension, with
  /// template strings representing function and parameter values substituted
  /// with actual values. These strings include: ${param:FOO},
  /// ${function:myFunc.url},
  /// ${function:myFunc.name}, and ${function:myFunc.location}
  final pulumi.Input<String?>? populatedPostinstallContent,

  /// Params whose values are only available at deployment time.
  /// Unlike other params, these will not be set as environment variables on
  /// functions. See a full list of system parameters at
  /// https://firebase.google.com/docs/extensions/publishers/parameters#system_parameters
  final pulumi.Input<Map<String, String>?>? systemParams,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedEventTypes': ?allowedEventTypes,
      'createTime': ?createTime,
      'eventarcChannel': ?eventarcChannel,
      'extensionRef': extensionRef,
      'extensionVersion': ?extensionVersion,
      'name': ?name,
      'params': params,
      'populatedPostinstallContent': ?populatedPostinstallContent,
      'systemParams': ?systemParams,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedEventTypes: pulumi.decodeOptionalInput(
        map['allowedEventTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      eventarcChannel: pulumi.decodeOptionalInput(
        map['eventarcChannel'],
        pulumi.decodeString,
      ),
      extensionRef: pulumi.decodeInput(
        map['extensionRef'],
        pulumi.decodeString,
      ),
      extensionVersion: pulumi.decodeOptionalInput(
        map['extensionVersion'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      params: pulumi.decodeInput(
        map['params'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      populatedPostinstallContent: pulumi.decodeOptionalInput(
        map['populatedPostinstallContent'],
        pulumi.decodeString,
      ),
      systemParams: pulumi.decodeOptionalInput(
        map['systemParams'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
