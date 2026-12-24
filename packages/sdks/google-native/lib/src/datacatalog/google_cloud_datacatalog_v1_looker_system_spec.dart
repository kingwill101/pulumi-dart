// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification that applies to entries that are part `LOOKER` system (user_specified_type)
class const GoogleCloudDatacatalogV1LookerSystemSpec({
  /// Name of the parent Looker Instance. Empty if it does not exist.
  final pulumi.Input<String?>? parentInstanceDisplayName,

  /// ID of the parent Looker Instance. Empty if it does not exist. Example value: `someinstance.looker.com`
  final pulumi.Input<String?>? parentInstanceId,

  /// Name of the parent Model. Empty if it does not exist.
  final pulumi.Input<String?>? parentModelDisplayName,

  /// ID of the parent Model. Empty if it does not exist.
  final pulumi.Input<String?>? parentModelId,

  /// Name of the parent View. Empty if it does not exist.
  final pulumi.Input<String?>? parentViewDisplayName,

  /// ID of the parent View. Empty if it does not exist.
  final pulumi.Input<String?>? parentViewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentInstanceDisplayName': ?parentInstanceDisplayName,
      'parentInstanceId': ?parentInstanceId,
      'parentModelDisplayName': ?parentModelDisplayName,
      'parentModelId': ?parentModelId,
      'parentViewDisplayName': ?parentViewDisplayName,
      'parentViewId': ?parentViewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentInstanceDisplayName: pulumi.decodeOptionalInput(
        map['parentInstanceDisplayName'],
        pulumi.decodeString,
      ),
      parentInstanceId: pulumi.decodeOptionalInput(
        map['parentInstanceId'],
        pulumi.decodeString,
      ),
      parentModelDisplayName: pulumi.decodeOptionalInput(
        map['parentModelDisplayName'],
        pulumi.decodeString,
      ),
      parentModelId: pulumi.decodeOptionalInput(
        map['parentModelId'],
        pulumi.decodeString,
      ),
      parentViewDisplayName: pulumi.decodeOptionalInput(
        map['parentViewDisplayName'],
        pulumi.decodeString,
      ),
      parentViewId: pulumi.decodeOptionalInput(
        map['parentViewId'],
        pulumi.decodeString,
      ),
    );
  }
}
