// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'powershell72_module_module_link.dart';

/// Input properties used for looking up and filtering Powershell72Module resources.
class const Powershell72ModuleState({
  /// The ID of Automation Account to manage this Watcher. Changing this forces a new Watcher to be created.
  final pulumi.Input<String?>? automationAccountId,

  /// A `moduleLink` block as defined below.
  final pulumi.Input<Powershell72ModuleModuleLink?>? moduleLink,

  /// Specifies the name of the Module. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountId': ?automationAccountId,
      'moduleLink':
          ?pulumi.Input.mapOptionalInputValue<
            Powershell72ModuleModuleLink,
            Map<String, dynamic>
          >(moduleLink, (value) => value.toMap()),
      'name': ?name,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountId: pulumi.decodeOptionalInput(
        map['automationAccountId'],
        pulumi.decodeString,
      ),
      moduleLink: pulumi.decodeOptionalObjectInput(
        map['moduleLink'],
        Powershell72ModuleModuleLink.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
