// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_discovery_get_bookshelf_args_doc}
/// Arguments for getBookshelf.
/// {@endtemplate}
/// {@macro pulumi_discovery_get_bookshelf_args_doc}
class const GetBookshelfArgs({
  /// The name of the Bookshelf
  required final pulumi.Input<String> bookshelfName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bookshelfName': bookshelfName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bookshelfName: pulumi.decodeInput(
        map['bookshelfName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
