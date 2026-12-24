// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PatchBaselineSource({
  /// Value of the yum repo configuration. For information about other options available for your yum repository configuration, see the [`dnf.conf` documentation](https://man7.org/linux/man-pages/man5/dnf.conf.5.html)
  required final pulumi.Input<String> configuration,

  /// Name specified to identify the patch source.
  required final pulumi.Input<String> name,

  /// Specific operating system versions a patch repository applies to, such as `"Ubuntu16.04"`, `"AmazonLinux2016.09"`, `"RedhatEnterpriseLinux7.2"` or `"Suse12.7"`. For lists of supported product values, see [PatchFilter](https://docs.aws.amazon.com/systems-manager/latest/APIReference/API_PatchFilter.html).
  required final pulumi.Input<List<String>> products,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'configuration': configuration,
      'name': name,
      'products': products,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      configuration: pulumi.decodeInput(
        map['configuration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      products: pulumi.decodeInput(
        map['products'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
