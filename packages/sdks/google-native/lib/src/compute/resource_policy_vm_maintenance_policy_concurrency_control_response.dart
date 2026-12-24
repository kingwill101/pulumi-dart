// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A concurrency control configuration. Defines a group config that, when attached to an instance, recognizes that instance as part of a group of instances where only up the concurrency_limit of instances in that group can undergo simultaneous maintenance. For more information: go/concurrency-control-design-doc
class const ResourcePolicyVmMaintenancePolicyConcurrencyControlResponse({
  required final pulumi.Input<int> concurrencyLimit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'concurrencyLimit': concurrencyLimit};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      concurrencyLimit: pulumi.decodeInput(
        map['concurrencyLimit'],
        pulumi.decodeInt,
      ),
    );
  }
}
