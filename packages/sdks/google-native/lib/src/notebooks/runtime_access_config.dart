// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runtime_access_config_access_type.dart';

/// Specifies the login configuration for Runtime
class const RuntimeAccessConfig({
  /// The type of access mode this instance.
  final pulumi.Input<RuntimeAccessConfigAccessType?>? accessType,

  /// The owner of this runtime after creation. Format: `alias@example.com` Currently supports one owner only.
  final pulumi.Input<String?>? runtimeOwner,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessType':
          ?pulumi.Input.mapOptionalInputValue<
            RuntimeAccessConfigAccessType,
            String
          >(accessType, (value) => value.wireValue),
      'runtimeOwner': ?runtimeOwner,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessType: pulumi.decodeEnumOptionalInput(
        map['accessType'],
        RuntimeAccessConfigAccessType.fromValue,
      ),
      runtimeOwner: pulumi.decodeOptionalInput(
        map['runtimeOwner'],
        pulumi.decodeString,
      ),
    );
  }
}
