// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_type_enum_value_response.dart';

/// Definition of EBSOptions
class const EBSOptionsResponse({
  /// &lt;p&gt;Indicates whether EBS volumes are attached to data nodes in an OpenSearch Service domain.&lt;/p&gt;
  final pulumi.Input<bool?>? ebsEnabled,

  /// &lt;p&gt;Specifies the baseline input/output (I/O) performance of EBS volumes attached to data nodes. Applicable only for the &lt;code&gt;gp3&lt;/code&gt; and provisioned IOPS EBS volume types.&lt;/p&gt;
  final pulumi.Input<int?>? iops,

  /// &lt;p&gt;Specifies the throughput (in MiB/s) of the EBS volumes attached to data nodes. Applicable only for the &lt;code&gt;gp3&lt;/code&gt; volume type.&lt;/p&gt;
  final pulumi.Input<int?>? throughput,

  /// &lt;p&gt;Specifies the size (in GiB) of EBS volumes attached to data nodes.&lt;/p&gt;
  final pulumi.Input<int?>? volumeSize,

  /// &lt;p&gt;Specifies the type of EBS volumes attached to data nodes.&lt;/p&gt;
  final pulumi.Input<VolumeTypeEnumValueResponse?>? volumeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ebsEnabled': ?ebsEnabled,
      'iops': ?iops,
      'throughput': ?throughput,
      'volumeSize': ?volumeSize,
      'volumeType':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeTypeEnumValueResponse,
            Map<String, dynamic>
          >(volumeType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ebsEnabled: pulumi.decodeOptionalInput(
        map['ebsEnabled'],
        pulumi.decodeBool,
      ),
      iops: pulumi.decodeOptionalInput(map['iops'], pulumi.decodeInt),
      throughput: pulumi.decodeOptionalInput(
        map['throughput'],
        pulumi.decodeInt,
      ),
      volumeSize: pulumi.decodeOptionalInput(
        map['volumeSize'],
        pulumi.decodeInt,
      ),
      volumeType: pulumi.decodeOptionalObjectInput(
        map['volumeType'],
        VolumeTypeEnumValueResponse.fromMap,
      ),
    );
  }
}
