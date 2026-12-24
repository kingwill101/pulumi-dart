// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authenticated_origin_pulls_config.dart';

/// {@template pulumi_index_authenticated_origin_pulls_authenticated_origin_pulls_args_doc}
/// The set of arguments for AuthenticatedOriginPulls.
/// {@endtemplate}
/// {@macro pulumi_index_authenticated_origin_pulls_authenticated_origin_pulls_args_doc}
class const AuthenticatedOriginPullsArgs({
  required final pulumi.Input<List<AuthenticatedOriginPullsConfig>> configs,

  /// Identifier.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configs':
          pulumi.Input.mapInputValue<
            List<AuthenticatedOriginPullsConfig>,
            List<Map<String, dynamic>>
          >(
            configs,
            (value) =>
                pulumi.Input.encodeList<
                  AuthenticatedOriginPullsConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configs: pulumi.decodeInput(
        map['configs'],
        (value) => pulumi.decodeObjectList(
          value,
          AuthenticatedOriginPullsConfig.fromMap,
        ),
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
