// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification that applies to entries that are part `LOOKER` system (user_specified_type)
class const GoogleCloudDatacatalogV1LookerSystemSpecResponse({
  /// Name of the parent Looker Instance. Empty if it does not exist.
  required final pulumi.Input<String> parentInstanceDisplayName,

  /// ID of the parent Looker Instance. Empty if it does not exist. Example value: `someinstance.looker.com`
  required final pulumi.Input<String> parentInstanceId,

  /// Name of the parent Model. Empty if it does not exist.
  required final pulumi.Input<String> parentModelDisplayName,

  /// ID of the parent Model. Empty if it does not exist.
  required final pulumi.Input<String> parentModelId,

  /// Name of the parent View. Empty if it does not exist.
  required final pulumi.Input<String> parentViewDisplayName,

  /// ID of the parent View. Empty if it does not exist.
  required final pulumi.Input<String> parentViewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentInstanceDisplayName': parentInstanceDisplayName,
      'parentInstanceId': parentInstanceId,
      'parentModelDisplayName': parentModelDisplayName,
      'parentModelId': parentModelId,
      'parentViewDisplayName': parentViewDisplayName,
      'parentViewId': parentViewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentInstanceDisplayName: pulumi.decodeInput(
        map['parentInstanceDisplayName'],
        pulumi.decodeString,
      ),
      parentInstanceId: pulumi.decodeInput(
        map['parentInstanceId'],
        pulumi.decodeString,
      ),
      parentModelDisplayName: pulumi.decodeInput(
        map['parentModelDisplayName'],
        pulumi.decodeString,
      ),
      parentModelId: pulumi.decodeInput(
        map['parentModelId'],
        pulumi.decodeString,
      ),
      parentViewDisplayName: pulumi.decodeInput(
        map['parentViewDisplayName'],
        pulumi.decodeString,
      ),
      parentViewId: pulumi.decodeInput(
        map['parentViewId'],
        pulumi.decodeString,
      ),
    );
  }
}
