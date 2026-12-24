// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZoneLockdownFilter({
  /// The timestamp of when the rule was created.
  final pulumi.Input<String?>? createdOn,

  /// A string to search for in the description of existing rules.
  final pulumi.Input<String?>? description,

  /// A string to search for in the description of existing rules.
  final pulumi.Input<String?>? descriptionSearch,

  /// A single IP address to search for in existing rules.
  final pulumi.Input<String?>? ip,

  /// A single IP address range to search for in existing rules.
  final pulumi.Input<String?>? ipRangeSearch,

  /// A single IP address to search for in existing rules.
  final pulumi.Input<String?>? ipSearch,

  /// The timestamp of when the rule was last modified.
  final pulumi.Input<String?>? modifiedOn,

  /// The priority of the rule to control the processing order. A lower number indicates higher priority. If not provided, any rules with a configured priority will be processed before rules without a priority.
  final pulumi.Input<double?>? priority,

  /// A single URI to search for in the list of URLs of existing rules.
  final pulumi.Input<String?>? uriSearch,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': ?createdOn,
      'description': ?description,
      'descriptionSearch': ?descriptionSearch,
      'ip': ?ip,
      'ipRangeSearch': ?ipRangeSearch,
      'ipSearch': ?ipSearch,
      'modifiedOn': ?modifiedOn,
      'priority': ?priority,
      'uriSearch': ?uriSearch,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      descriptionSearch: pulumi.decodeOptionalInput(
        map['descriptionSearch'],
        pulumi.decodeString,
      ),
      ip: pulumi.decodeOptionalInput(map['ip'], pulumi.decodeString),
      ipRangeSearch: pulumi.decodeOptionalInput(
        map['ipRangeSearch'],
        pulumi.decodeString,
      ),
      ipSearch: pulumi.decodeOptionalInput(
        map['ipSearch'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      uriSearch: pulumi.decodeOptionalInput(
        map['uriSearch'],
        pulumi.decodeString,
      ),
    );
  }
}
