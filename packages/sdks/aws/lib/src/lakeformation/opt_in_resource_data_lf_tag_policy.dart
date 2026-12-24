// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const OptInResourceDataLfTagPolicy({
  /// Identifier for the Data Catalog. By default, it is the account ID of the caller. The Data Catalog is the persistent metadata store. It contains database definitions, table definitions, and other control information to manage your Lake Formation environment.
  final pulumi.Input<String?>? catalogId,

  /// Name of the saved expression to match. If provided, permissions are granted to the Data Catalog resources whose assigned LF-Tags match the expression body of the saved expression under the provided expression name.
  final pulumi.Input<String?>? expressionName,

  /// List of LF-tag conditions or a saved expression that apply to the resource's LF-Tag policy.
  final pulumi.Input<List<String>?>? expressions,

  /// Resource type for which the LF-tag policy applies.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogId': ?catalogId,
      'expressionName': ?expressionName,
      'expressions': ?expressions,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogId: pulumi.decodeOptionalInput(
        map['catalogId'],
        pulumi.decodeString,
      ),
      expressionName: pulumi.decodeOptionalInput(
        map['expressionName'],
        pulumi.decodeString,
      ),
      expressions: pulumi.decodeOptionalInput(
        map['expressions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
