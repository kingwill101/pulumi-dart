// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_memory_backing_memory_access.dart';
import 'domain_memory_backing_memory_allocation.dart';
import 'domain_memory_backing_memory_huge_pages.dart';
import 'domain_memory_backing_memory_source.dart';

class const DomainMemoryBacking({
  /// Defines the access mode for the memory backing, which influences how memory is treated by the hypervisor.
  final pulumi.Input<DomainMemoryBackingMemoryAccess?>? memoryAccess,

  /// Configures the allocation properties for the memory backing of the domain, affecting its performance.
  final pulumi.Input<DomainMemoryBackingMemoryAllocation?>? memoryAllocation,

  /// Controls whether memory discard is enabled, allowing the hypervisor to reclaim unused memory.
  final pulumi.Input<bool?>? memoryDiscard,

  /// Configures the use of huge pages for memory allocation, which can improve performance by reducing page table overhead.
  final pulumi.Input<DomainMemoryBackingMemoryHugePages?>? memoryHugePages,

  /// Controls whether the memory backing is locked, preventing it from being swapped or moved.
  final pulumi.Input<bool?>? memoryLocked,

  /// Configures whether shared pages are forbidden for the domain, affecting memory sharing behaviors.
  final pulumi.Input<bool?>? memoryNosharepages,

  /// Specifies the source from which the memory backing is allocated, influencing its origin.
  final pulumi.Input<DomainMemoryBackingMemorySource?>? memorySource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'memoryAccess':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMemoryBackingMemoryAccess,
            Map<String, dynamic>
          >(memoryAccess, (value) => value.toMap()),
      'memoryAllocation':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMemoryBackingMemoryAllocation,
            Map<String, dynamic>
          >(memoryAllocation, (value) => value.toMap()),
      'memoryDiscard': ?memoryDiscard,
      'memoryHugePages':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMemoryBackingMemoryHugePages,
            Map<String, dynamic>
          >(memoryHugePages, (value) => value.toMap()),
      'memoryLocked': ?memoryLocked,
      'memoryNosharepages': ?memoryNosharepages,
      'memorySource':
          ?pulumi.Input.mapOptionalInputValue<
            DomainMemoryBackingMemorySource,
            Map<String, dynamic>
          >(memorySource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      memoryAccess: pulumi.decodeOptionalObjectInput(
        map['memoryAccess'],
        DomainMemoryBackingMemoryAccess.fromMap,
      ),
      memoryAllocation: pulumi.decodeOptionalObjectInput(
        map['memoryAllocation'],
        DomainMemoryBackingMemoryAllocation.fromMap,
      ),
      memoryDiscard: pulumi.decodeOptionalInput(
        map['memoryDiscard'],
        pulumi.decodeBool,
      ),
      memoryHugePages: pulumi.decodeOptionalObjectInput(
        map['memoryHugePages'],
        DomainMemoryBackingMemoryHugePages.fromMap,
      ),
      memoryLocked: pulumi.decodeOptionalInput(
        map['memoryLocked'],
        pulumi.decodeBool,
      ),
      memoryNosharepages: pulumi.decodeOptionalInput(
        map['memoryNosharepages'],
        pulumi.decodeBool,
      ),
      memorySource: pulumi.decodeOptionalObjectInput(
        map['memorySource'],
        DomainMemoryBackingMemorySource.fromMap,
      ),
    );
  }
}
