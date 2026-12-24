// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionBackendServiceCustomMetric({
  /// If true, the metric data is not used for load balancing.
  required final pulumi.Input<bool> dryRun,

  /// Name of a custom utilization signal. The name must be 1-64 characters
  /// long and match the regular expression a-z? which
  /// means the first character must be a lowercase letter, and all following
  /// characters must be a dash, period, underscore, lowercase letter, or
  /// digit, except the last character, which cannot be a dash, period, or
  /// underscore. For usage guidelines, see Custom Metrics balancing mode. This
  /// field can only be used for a global or regional backend service with the
  /// loadBalancingScheme set to &lt;code&gt;EXTERNAL_MANAGED&lt;/code&gt;,
  /// &lt;code&gt;INTERNAL_MANAGED&lt;/code&gt; &lt;code&gt;INTERNAL_SELF_MANAGED&lt;/code&gt;.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dryRun': dryRun, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dryRun: pulumi.decodeInput(map['dryRun'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
