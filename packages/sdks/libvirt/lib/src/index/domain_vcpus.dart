// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_vcpus_vcpus.dart';

class const DomainVcpus({
  /// Represents a single virtual CPU configuration within the domain, allowing for detailed settings per vCPU.
  final pulumi.Input<List<DomainVcpusVcpus>?>? vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vcpus':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainVcpusVcpus>,
            List<Map<String, dynamic>>
          >(
            vcpus,
            (value) =>
                pulumi.Input.encodeList<DomainVcpusVcpus, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vcpus: pulumi.decodeOptionalInput(
        map['vcpus'],
        (value) => pulumi.decodeObjectList(value, DomainVcpusVcpus.fromMap),
      ),
    );
  }
}
