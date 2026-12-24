// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering AttachedNetwork resources.
class const AttachedNetworkState({
  /// The ID of the associated Dev Center. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? devCenterId,

  /// Specifies the name of this Dev Center Attached Network. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the Dev Center Network Connection you want to attach. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? networkConnectionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'devCenterId': ?devCenterId,
      'name': ?name,
      'networkConnectionId': ?networkConnectionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      devCenterId: pulumi.decodeOptionalInput(
        map['devCenterId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      networkConnectionId: pulumi.decodeOptionalInput(
        map['networkConnectionId'],
        pulumi.decodeString,
      ),
    );
  }
}
