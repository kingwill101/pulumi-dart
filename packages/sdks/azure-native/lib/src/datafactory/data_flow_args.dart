import 'package:pulumi/pulumi.dart' as pulumi;

import 'flowlet.dart';
import 'mapping_data_flow.dart';
import 'wrangling_data_flow.dart';

/// {@template pulumi_datafactory_data_flow_args_doc}
/// The set of arguments for DataFlow.
/// {@endtemplate}
/// {@macro pulumi_datafactory_data_flow_args_doc}
class const DataFlowArgs({
  /// The data flow name.
  final pulumi.Input<String?>? dataFlowName,

  /// The factory name.
  required final pulumi.Input<String> factoryName,

  /// Data flow properties.
  required final pulumi.Input<dynamic> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  /// Typed view of [properties].
  pulumi.Output<DataFlowArgsPropertiesUnion> get propertiesValue =>
      pulumi.decodeUnionInput<DataFlowArgsPropertiesUnion>(
        properties,
        DataFlowArgsPropertiesUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFlowName': ?dataFlowName,
      'factoryName': factoryName,
      'properties': properties,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFlowName: pulumi.decodeOptionalInput(
        map['dataFlowName'],
        pulumi.decodeString,
      ),
      factoryName: pulumi.decodeInput(map['factoryName'], pulumi.decodeString),
      properties: pulumi.decodeInput(map['properties'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class DataFlowArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DataFlowArgsPropertiesUnion item => item,
    Flowlet item => DataFlowArgsPropertiesUnionAsFlowlet(item),
    MappingDataFlow item => DataFlowArgsPropertiesUnionAsMappingDataFlow(item),
    WranglingDataFlow item => DataFlowArgsPropertiesUnionAsWranglingDataFlow(
      item,
    ),
    Map map => pulumi.decodeObject(map, DataFlowArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid DataFlowArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'Flowlet' => DataFlowArgsPropertiesUnionAsFlowlet(Flowlet.fromMap(map)),
    'MappingDataFlow' => DataFlowArgsPropertiesUnionAsMappingDataFlow(
      MappingDataFlow.fromMap(map),
    ),
    'WranglingDataFlow' => DataFlowArgsPropertiesUnionAsWranglingDataFlow(
      WranglingDataFlow.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DataFlowArgsPropertiesUnion discriminator',
    ),
  };
}

final class const DataFlowArgsPropertiesUnionAsFlowlet(final Flowlet value)
    extends DataFlowArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'Flowlet', ...value.toMap()};
}

final class const DataFlowArgsPropertiesUnionAsMappingDataFlow(
  final MappingDataFlow value,
) extends DataFlowArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'MappingDataFlow', ...value.toMap()};
}

final class const DataFlowArgsPropertiesUnionAsWranglingDataFlow(
  final WranglingDataFlow value,
) extends DataFlowArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'WranglingDataFlow',
    ...value.toMap(),
  };
}
