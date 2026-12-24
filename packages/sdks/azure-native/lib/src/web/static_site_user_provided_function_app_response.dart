// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A static site user provided function.
class const StaticSiteUserProvidedFunctionAppResponse({
  /// The date and time on which the function app was registered with the static site.
  required final pulumi.Input<String> createdOn,

  /// The region of the function app registered with the static site
  final pulumi.Input<String?>? functionAppRegion,

  /// The resource id of the function app registered with the static site
  final pulumi.Input<String?>? functionAppResourceId,

  /// Resource Id.
  required final pulumi.Input<String> id,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Resource Name.
  required final pulumi.Input<String> name,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'functionAppRegion': ?functionAppRegion,
      'functionAppResourceId': ?functionAppResourceId,
      'id': id,
      'kind': ?kind,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      functionAppRegion: pulumi.decodeOptionalInput(
        map['functionAppRegion'],
        pulumi.decodeString,
      ),
      functionAppResourceId: pulumi.decodeOptionalInput(
        map['functionAppResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
