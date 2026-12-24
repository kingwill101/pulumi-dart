// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability_configuration_argo_cd.dart';

class const CapabilityConfiguration({
  /// ArgoCD configuration. See `argoCd` below.
  final pulumi.Input<CapabilityConfigurationArgoCd?>? argoCd,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'argoCd':
          ?pulumi.Input.mapOptionalInputValue<
            CapabilityConfigurationArgoCd,
            Map<String, dynamic>
          >(argoCd, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      argoCd: pulumi.decodeOptionalObjectInput(
        map['argoCd'],
        CapabilityConfigurationArgoCd.fromMap,
      ),
    );
  }
}
