// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_bhyve_commandline_arg.dart';
import 'domain_bhyve_commandline_env.dart';

class const DomainBhyveCommandline({
  /// Lists additional bhyve command-line arguments to append in order when starting the domain.
  ///
  /// See: &lt;https://libvirt.org/drvbhyve.html&gt;
  final pulumi.Input<List<DomainBhyveCommandlineArg>?>? args,

  /// Lists environment variables to provide to the bhyve process when starting the domain.
  final pulumi.Input<List<DomainBhyveCommandlineEnv>?>? envs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainBhyveCommandlineArg>,
            List<Map<String, dynamic>>
          >(
            args,
            (value) =>
                pulumi.Input.encodeList<
                  DomainBhyveCommandlineArg,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainBhyveCommandlineEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  DomainBhyveCommandlineEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) =>
            pulumi.decodeObjectList(value, DomainBhyveCommandlineArg.fromMap),
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) =>
            pulumi.decodeObjectList(value, DomainBhyveCommandlineEnv.fromMap),
      ),
    );
  }
}
