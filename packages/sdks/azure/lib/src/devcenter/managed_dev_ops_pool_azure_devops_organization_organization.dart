// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDevOpsPoolAzureDevopsOrganizationOrganization({
  /// Specifies how many machines can be created at maximum in this organization out of the `maximumConcurrency` of the pool. Possible values range between `1` and `10000`.
  ///
  /// &gt; **Note:** The sum of `parallelism` across orgs should be equal to `maximumConcurrency`.
  required final pulumi.Input<int> parallelism,

  /// List of projects in which the pool should be created.
  ///
  /// &gt; **Note:** Please refer to [Azure DevOps Project Names](https://learn.microsoft.com/azure/devops/organizations/settings/naming-restrictions?view=azure-devops#project-names) for more information on project naming restrictions.
  final pulumi.Input<List<String>?>? projects,

  /// The Azure DevOps organization URL in which the pool should be created. It must end with a letter or number.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelism': parallelism,
      'projects': ?projects,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parallelism: pulumi.decodeInput(map['parallelism'], pulumi.decodeInt),
      projects: pulumi.decodeOptionalInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
