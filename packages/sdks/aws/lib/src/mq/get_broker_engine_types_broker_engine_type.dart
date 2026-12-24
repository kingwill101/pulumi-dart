// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_broker_engine_types_broker_engine_type_engine_version.dart';

class const GetBrokerEngineTypesBrokerEngineType({
  /// MQ engine type to return version details for.
  required final pulumi.Input<String> engineType,

  /// List of engine versions. See `engineVersions` Block.
  required final pulumi.Input<
    List<GetBrokerEngineTypesBrokerEngineTypeEngineVersion>
  >
  engineVersions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'engineType': engineType,
      'engineVersions':
          pulumi.Input.mapInputValue<
            List<GetBrokerEngineTypesBrokerEngineTypeEngineVersion>,
            List<Map<String, dynamic>>
          >(
            engineVersions,
            (value) =>
                pulumi.Input.encodeList<
                  GetBrokerEngineTypesBrokerEngineTypeEngineVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      engineType: pulumi.decodeInput(map['engineType'], pulumi.decodeString),
      engineVersions: pulumi.decodeInput(
        map['engineVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBrokerEngineTypesBrokerEngineTypeEngineVersion.fromMap,
        ),
      ),
    );
  }
}
