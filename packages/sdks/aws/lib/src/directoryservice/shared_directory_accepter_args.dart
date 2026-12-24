// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directoryservice_shared_directory_accepter_shared_directory_accepter_args_doc}
/// The set of arguments for SharedDirectoryAccepter.
/// {@endtemplate}
/// {@macro pulumi_directoryservice_shared_directory_accepter_shared_directory_accepter_args_doc}
class const SharedDirectoryAccepterArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Identifier of the directory that is stored in the directory consumer account that corresponds to the shared directory in the owner account.
  required final pulumi.Input<String> sharedDirectoryId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'sharedDirectoryId': sharedDirectoryId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sharedDirectoryId: pulumi.decodeInput(
        map['sharedDirectoryId'],
        pulumi.decodeString,
      ),
    );
  }
}
