// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbSystemShapesDbSystemShape({
  /// Indicates if the shape supports database and storage server types.
  required final pulumi.Input<bool> areServerTypesSupported,

  /// The maximum number of CPU cores that can be enabled on the DB system for this shape.
  required final pulumi.Input<int> availableCoreCount,

  /// The maximum number of CPU cores per database node that can be enabled for this shape. Only applicable to the flex Exadata shape, ExaCC Elastic shapes and VM Flex shapes.
  required final pulumi.Input<int> availableCoreCountPerNode,

  /// The maximum data storage that can be enabled for this shape.
  required final pulumi.Input<int> availableDataStorageInTbs,

  /// The maximum data storage available per storage server for this shape. Only applicable to ExaCC Elastic shapes.
  required final pulumi.Input<int> availableDataStoragePerServerInTbs,

  /// The maximum DB Node storage available per database node for this shape. Only applicable to ExaCC Elastic shapes.
  required final pulumi.Input<int> availableDbNodePerNodeInGbs,

  /// The maximum DB Node storage that can be enabled for this shape.
  required final pulumi.Input<int> availableDbNodeStorageInGbs,

  /// The maximum memory that can be enabled for this shape.
  required final pulumi.Input<int> availableMemoryInGbs,

  /// The maximum memory available per database node for this shape. Only applicable to ExaCC Elastic shapes.
  required final pulumi.Input<int> availableMemoryPerNodeInGbs,

  /// The compute model of the Exadata Infrastructure.
  required final pulumi.Input<String> computeModel,

  /// The discrete number by which the CPU core count for this shape can be increased or decreased.
  required final pulumi.Input<int> coreCountIncrement,

  /// The display name of the shape used for the DB system.
  required final pulumi.Input<String> displayName,

  /// The maximum number of compute servers available for this shape.
  required final pulumi.Input<int> maximumNodeCount,

  /// The maximum number of Exadata storage servers available for the Exadata infrastructure.
  required final pulumi.Input<int> maximumStorageCount,

  /// The minimum number of CPU cores that can be enabled on the DB system for this shape.
  required final pulumi.Input<int> minimumCoreCount,

  /// The minimum number of CPU cores that can be enabled per node for this shape.
  required final pulumi.Input<int> minimumCoreCountPerNode,

  /// The minimum data storage that need be allocated for this shape.
  required final pulumi.Input<int> minimumDataStorageInTbs,

  /// The minimum DB Node storage that need be allocated per node for this shape.
  required final pulumi.Input<int> minimumDbNodeStoragePerNodeInGbs,

  /// The minimum memory that need be allocated per node for this shape.
  required final pulumi.Input<int> minimumMemoryPerNodeInGbs,

  /// The minimum number of compute servers available for this shape.
  required final pulumi.Input<int> minimumNodeCount,

  /// The minimum number of Exadata storage servers available for the Exadata infrastructure.
  required final pulumi.Input<int> minimumStorageCount,

  /// The runtime minimum number of compute servers available for this shape.
  required final pulumi.Input<int> runtimeMinimumCoreCount,

  /// The family of the shape used for the DB system.
  required final pulumi.Input<String> shapeFamily,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'areServerTypesSupported': areServerTypesSupported,
      'availableCoreCount': availableCoreCount,
      'availableCoreCountPerNode': availableCoreCountPerNode,
      'availableDataStorageInTbs': availableDataStorageInTbs,
      'availableDataStoragePerServerInTbs': availableDataStoragePerServerInTbs,
      'availableDbNodePerNodeInGbs': availableDbNodePerNodeInGbs,
      'availableDbNodeStorageInGbs': availableDbNodeStorageInGbs,
      'availableMemoryInGbs': availableMemoryInGbs,
      'availableMemoryPerNodeInGbs': availableMemoryPerNodeInGbs,
      'computeModel': computeModel,
      'coreCountIncrement': coreCountIncrement,
      'displayName': displayName,
      'maximumNodeCount': maximumNodeCount,
      'maximumStorageCount': maximumStorageCount,
      'minimumCoreCount': minimumCoreCount,
      'minimumCoreCountPerNode': minimumCoreCountPerNode,
      'minimumDataStorageInTbs': minimumDataStorageInTbs,
      'minimumDbNodeStoragePerNodeInGbs': minimumDbNodeStoragePerNodeInGbs,
      'minimumMemoryPerNodeInGbs': minimumMemoryPerNodeInGbs,
      'minimumNodeCount': minimumNodeCount,
      'minimumStorageCount': minimumStorageCount,
      'runtimeMinimumCoreCount': runtimeMinimumCoreCount,
      'shapeFamily': shapeFamily,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      areServerTypesSupported: pulumi.decodeInput(
        map['areServerTypesSupported'],
        pulumi.decodeBool,
      ),
      availableCoreCount: pulumi.decodeInput(
        map['availableCoreCount'],
        pulumi.decodeInt,
      ),
      availableCoreCountPerNode: pulumi.decodeInput(
        map['availableCoreCountPerNode'],
        pulumi.decodeInt,
      ),
      availableDataStorageInTbs: pulumi.decodeInput(
        map['availableDataStorageInTbs'],
        pulumi.decodeInt,
      ),
      availableDataStoragePerServerInTbs: pulumi.decodeInput(
        map['availableDataStoragePerServerInTbs'],
        pulumi.decodeInt,
      ),
      availableDbNodePerNodeInGbs: pulumi.decodeInput(
        map['availableDbNodePerNodeInGbs'],
        pulumi.decodeInt,
      ),
      availableDbNodeStorageInGbs: pulumi.decodeInput(
        map['availableDbNodeStorageInGbs'],
        pulumi.decodeInt,
      ),
      availableMemoryInGbs: pulumi.decodeInput(
        map['availableMemoryInGbs'],
        pulumi.decodeInt,
      ),
      availableMemoryPerNodeInGbs: pulumi.decodeInput(
        map['availableMemoryPerNodeInGbs'],
        pulumi.decodeInt,
      ),
      computeModel: pulumi.decodeInput(
        map['computeModel'],
        pulumi.decodeString,
      ),
      coreCountIncrement: pulumi.decodeInput(
        map['coreCountIncrement'],
        pulumi.decodeInt,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      maximumNodeCount: pulumi.decodeInput(
        map['maximumNodeCount'],
        pulumi.decodeInt,
      ),
      maximumStorageCount: pulumi.decodeInput(
        map['maximumStorageCount'],
        pulumi.decodeInt,
      ),
      minimumCoreCount: pulumi.decodeInput(
        map['minimumCoreCount'],
        pulumi.decodeInt,
      ),
      minimumCoreCountPerNode: pulumi.decodeInput(
        map['minimumCoreCountPerNode'],
        pulumi.decodeInt,
      ),
      minimumDataStorageInTbs: pulumi.decodeInput(
        map['minimumDataStorageInTbs'],
        pulumi.decodeInt,
      ),
      minimumDbNodeStoragePerNodeInGbs: pulumi.decodeInput(
        map['minimumDbNodeStoragePerNodeInGbs'],
        pulumi.decodeInt,
      ),
      minimumMemoryPerNodeInGbs: pulumi.decodeInput(
        map['minimumMemoryPerNodeInGbs'],
        pulumi.decodeInt,
      ),
      minimumNodeCount: pulumi.decodeInput(
        map['minimumNodeCount'],
        pulumi.decodeInt,
      ),
      minimumStorageCount: pulumi.decodeInput(
        map['minimumStorageCount'],
        pulumi.decodeInt,
      ),
      runtimeMinimumCoreCount: pulumi.decodeInput(
        map['runtimeMinimumCoreCount'],
        pulumi.decodeInt,
      ),
      shapeFamily: pulumi.decodeInput(map['shapeFamily'], pulumi.decodeString),
    );
  }
}
