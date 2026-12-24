// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbSystemShapesDbSystemShape({
  /// Maximum number of CPU cores that can be enabled for the shape.
  required final pulumi.Input<int> availableCoreCount,

  /// Maximum number of CPU cores per DB node that can be enabled for the shape.
  required final pulumi.Input<int> availableCoreCountPerNode,

  /// Maximum amount of data storage, in terabytes (TB), that can be enabled for the shape.
  required final pulumi.Input<int> availableDataStorageInTbs,

  /// Maximum amount of data storage, in terabytes (TB), that's available per storage server for the shape.
  required final pulumi.Input<int> availableDataStoragePerServerInTbs,

  /// Maximum amount of DB node storage, in gigabytes (GB), that's available per DB node for the shape.
  required final pulumi.Input<int> availableDbNodePerNodeInGbs,

  /// Maximum amount of DB node storage, in gigabytes (GB), that can be enabled for the shape.
  required final pulumi.Input<int> availableDbNodeStorageInGbs,

  /// Maximum amount of memory, in gigabytes (GB), that can be enabled for the shape.
  required final pulumi.Input<int> availableMemoryInGbs,

  /// Maximum amount of memory, in gigabytes (GB), that's available per DB node for the shape.
  required final pulumi.Input<int> availableMemoryPerNodeInGbs,

  /// Discrete number by which the CPU core count for the shape can be increased or decreased.
  required final pulumi.Input<int> coreCountIncrement,

  /// Maximum number of Exadata storage servers available for the shape.
  required final pulumi.Input<int> maxStorageCount,

  /// Maximum number of compute servers available for the shape.
  required final pulumi.Input<int> maximumNodeCount,

  /// Minimum number of CPU cores that can be enabled per node for the shape.
  required final pulumi.Input<int> minCoreCountPerNode,

  /// Minimum amount of data storage, in terabytes (TB), that must be allocated for the shape.
  required final pulumi.Input<int> minDataStorageInTbs,

  /// Minimum amount of DB node storage, in gigabytes (GB), that must be allocated per DB node for the shape.
  required final pulumi.Input<int> minDbNodeStoragePerNodeInGbs,

  /// Minimum amount of memory, in gigabytes (GB), that must be allocated per DB node for the shape.
  required final pulumi.Input<int> minMemoryPerNodeInGbs,

  /// Minimum number of Exadata storage servers available for the shape.
  required final pulumi.Input<int> minStorageCount,

  /// Minimum number of CPU cores that can be enabled for the shape.
  required final pulumi.Input<int> minimumCoreCount,

  /// Minimum number of compute servers available for the shape.
  required final pulumi.Input<int> minimumNodeCount,

  /// Name of the shape.
  required final pulumi.Input<String> name,

  /// Runtime minimum number of CPU cores that can be enabled for the shape.
  required final pulumi.Input<int> runtimeMinimumCoreCount,

  /// Family of the shape.
  required final pulumi.Input<String> shapeFamily,

  /// Shape type, determined by the CPU hardware.
  required final pulumi.Input<String> shapeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availableCoreCount': availableCoreCount,
      'availableCoreCountPerNode': availableCoreCountPerNode,
      'availableDataStorageInTbs': availableDataStorageInTbs,
      'availableDataStoragePerServerInTbs': availableDataStoragePerServerInTbs,
      'availableDbNodePerNodeInGbs': availableDbNodePerNodeInGbs,
      'availableDbNodeStorageInGbs': availableDbNodeStorageInGbs,
      'availableMemoryInGbs': availableMemoryInGbs,
      'availableMemoryPerNodeInGbs': availableMemoryPerNodeInGbs,
      'coreCountIncrement': coreCountIncrement,
      'maxStorageCount': maxStorageCount,
      'maximumNodeCount': maximumNodeCount,
      'minCoreCountPerNode': minCoreCountPerNode,
      'minDataStorageInTbs': minDataStorageInTbs,
      'minDbNodeStoragePerNodeInGbs': minDbNodeStoragePerNodeInGbs,
      'minMemoryPerNodeInGbs': minMemoryPerNodeInGbs,
      'minStorageCount': minStorageCount,
      'minimumCoreCount': minimumCoreCount,
      'minimumNodeCount': minimumNodeCount,
      'name': name,
      'runtimeMinimumCoreCount': runtimeMinimumCoreCount,
      'shapeFamily': shapeFamily,
      'shapeType': shapeType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      coreCountIncrement: pulumi.decodeInput(
        map['coreCountIncrement'],
        pulumi.decodeInt,
      ),
      maxStorageCount: pulumi.decodeInput(
        map['maxStorageCount'],
        pulumi.decodeInt,
      ),
      maximumNodeCount: pulumi.decodeInput(
        map['maximumNodeCount'],
        pulumi.decodeInt,
      ),
      minCoreCountPerNode: pulumi.decodeInput(
        map['minCoreCountPerNode'],
        pulumi.decodeInt,
      ),
      minDataStorageInTbs: pulumi.decodeInput(
        map['minDataStorageInTbs'],
        pulumi.decodeInt,
      ),
      minDbNodeStoragePerNodeInGbs: pulumi.decodeInput(
        map['minDbNodeStoragePerNodeInGbs'],
        pulumi.decodeInt,
      ),
      minMemoryPerNodeInGbs: pulumi.decodeInput(
        map['minMemoryPerNodeInGbs'],
        pulumi.decodeInt,
      ),
      minStorageCount: pulumi.decodeInput(
        map['minStorageCount'],
        pulumi.decodeInt,
      ),
      minimumCoreCount: pulumi.decodeInput(
        map['minimumCoreCount'],
        pulumi.decodeInt,
      ),
      minimumNodeCount: pulumi.decodeInput(
        map['minimumNodeCount'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      runtimeMinimumCoreCount: pulumi.decodeInput(
        map['runtimeMinimumCoreCount'],
        pulumi.decodeInt,
      ),
      shapeFamily: pulumi.decodeInput(map['shapeFamily'], pulumi.decodeString),
      shapeType: pulumi.decodeInput(map['shapeType'], pulumi.decodeString),
    );
  }
}
