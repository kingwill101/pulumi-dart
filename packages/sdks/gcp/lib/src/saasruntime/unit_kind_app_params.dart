// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'unit_kind_app_params_scope.dart';

class const UnitKindAppParams({
  /// Grouping used to construct the name of the App Hub Application.
  /// Multiple UnitKinds can specify the same group to use the same
  /// Application across their respective Units. Corresponds to the
  /// appBoundaryId in the ADC composite ApplicationTemplate. If empty,
  /// the service creates no App Hub application.
  final pulumi.Input<String?>? group,

  /// Corresponds to the scope in the ADC composite ApplicationTemplate.
  /// Structure is documented below.
  final pulumi.Input<UnitKindAppParamsScope?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'group': ?group,
      'scope':
          ?pulumi.Input.mapOptionalInputValue<
            UnitKindAppParamsScope,
            Map<String, dynamic>
          >(scope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      scope: pulumi.decodeOptionalObjectInput(
        map['scope'],
        UnitKindAppParamsScope.fromMap,
      ),
    );
  }
}
