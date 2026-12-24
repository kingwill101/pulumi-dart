// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'amd_sev_snp_specification_enum_value.dart';

/// Definition of CpuOptions
class const CpuOptions({
  /// &lt;p&gt;Indicates whether the instance is enabled for AMD SEV-SNP. For more information, see &lt;a href='https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/sev-snp.html'&gt;AMD SEV-SNP&lt;/a&gt;.&lt;/p&gt;
  final pulumi.Input<AmdSevSnpSpecificationEnumValue?>? amdSevSnp,

  /// &lt;p&gt;The number of CPU cores for the instance.&lt;/p&gt;
  final pulumi.Input<int?>? coreCount,

  /// &lt;p&gt;The number of threads per CPU core.&lt;/p&gt;
  final pulumi.Input<int?>? threadsPerCore,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amdSevSnp':
          ?pulumi.Input.mapOptionalInputValue<
            AmdSevSnpSpecificationEnumValue,
            Map<String, dynamic>
          >(amdSevSnp, (value) => value.toMap()),
      'coreCount': ?coreCount,
      'threadsPerCore': ?threadsPerCore,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amdSevSnp: pulumi.decodeOptionalObjectInput(
        map['amdSevSnp'],
        AmdSevSnpSpecificationEnumValue.fromMap,
      ),
      coreCount: pulumi.decodeOptionalInput(map['coreCount'], pulumi.decodeInt),
      threadsPerCore: pulumi.decodeOptionalInput(
        map['threadsPerCore'],
        pulumi.decodeInt,
      ),
    );
  }
}
