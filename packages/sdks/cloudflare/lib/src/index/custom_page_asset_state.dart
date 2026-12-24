// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomPageAsset resources.
class const CustomPageAssetState({
  /// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
  final pulumi.Input<String?>? accountId,

  /// A short description of the custom asset.
  final pulumi.Input<String?>? description,
  final pulumi.Input<String?>? lastUpdated,

  /// The unique name of the custom asset. Can only contain letters (A-Z, a-z), numbers (0-9), and underscores (_).
  final pulumi.Input<String?>? name,

  /// The size of the asset content in bytes.
  final pulumi.Input<int?>? sizeBytes,

  /// The URL where the asset content is fetched from.
  final pulumi.Input<String?>? url,

  /// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'description': ?description,
      'lastUpdated': ?lastUpdated,
      'name': ?name,
      'sizeBytes': ?sizeBytes,
      'url': ?url,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sizeBytes: pulumi.decodeOptionalInput(map['sizeBytes'], pulumi.decodeInt),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
