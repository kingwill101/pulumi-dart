// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProjectProvisionSaasParams({
  /// Set to `true` to specify that the caller has read and consents to the
  /// Terms for business edition quality of service.
  final pulumi.Input<bool?>? acceptBizQos,

  /// Indicates whether the current request is for Business edition (`true`)
  /// or not (`false`).
  final pulumi.Input<bool?>? isBiz,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'acceptBizQos': ?acceptBizQos, 'isBiz': ?isBiz};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceptBizQos: pulumi.decodeOptionalInput(
        map['acceptBizQos'],
        pulumi.decodeBool,
      ),
      isBiz: pulumi.decodeOptionalInput(map['isBiz'], pulumi.decodeBool),
    );
  }
}
