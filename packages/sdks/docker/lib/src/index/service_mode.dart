// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_mode_replicated.dart';

class const ServiceMode({
  /// The global service mode. Defaults to `false`
  final pulumi.Input<bool?>? global,

  /// The replicated service mode
  final pulumi.Input<ServiceModeReplicated?>? replicated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'global': ?global,
      'replicated':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceModeReplicated,
            Map<String, dynamic>
          >(replicated, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      global: pulumi.decodeOptionalInput(map['global'], pulumi.decodeBool),
      replicated: pulumi.decodeOptionalObjectInput(
        map['replicated'],
        ServiceModeReplicated.fromMap,
      ),
    );
  }
}
