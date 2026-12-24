// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDevOpsPoolAzureDevopsOrganizationOrganization({
  /// Maximum numbers of machines in this organization out of the `maximumConcurrency` of the pool.
  required final pulumi.Input<int> parallelism,

  /// A list of projects in which the pool should be created.
  required final pulumi.Input<List<String>> projects,

  /// The URL of the Azure DevOps organization.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelism': parallelism,
      'projects': projects,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parallelism: pulumi.decodeInput(map['parallelism'], pulumi.decodeInt),
      projects: pulumi.decodeInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
