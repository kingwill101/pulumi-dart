// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'builder_version.dart';
import 'cache_from.dart';

/// The Docker build context
class const DockerBuild({
  /// Custom host-to-IP mappings to use while building (format: "host:ip")
  final pulumi.Input<List<String>?>? addHosts,

  /// An optional map of named build-time argument variables to set during the Docker build. This flag allows you to pass build-time variables that can be accessed like environment variables inside the RUN instruction.
  final pulumi.Input<Map<String, String>?>? args,

  /// The version of the Docker builder.
  final pulumi.Input<BuilderVersion?>? builderVersion,

  /// A list of image names to use as build cache. Images provided must have a cache manifest. Must provide authentication to cache registry.
  final pulumi.Input<CacheFrom?>? cacheFrom,

  /// The path to the build context to use.
  final pulumi.Input<String?>? context,

  /// The path to the Dockerfile to use.
  final pulumi.Input<String?>? dockerfile,

  /// Set the networking mode for RUN instructions
  final pulumi.Input<String?>? network,

  /// The architecture of the platform you want to build this image for, e.g. `linux/arm64`.
  final pulumi.Input<String?>? platform,

  /// The target of the Dockerfile to build
  final pulumi.Input<String?>? target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addHosts': ?addHosts,
      'args': ?args,
      'builderVersion':
          ?pulumi.Input.mapOptionalInputValue<BuilderVersion, String>(
            builderVersion,
            (value) => value.wireValue,
          ),
      'cacheFrom':
          ?pulumi.Input.mapOptionalInputValue<CacheFrom, Map<String, dynamic>>(
            cacheFrom,
            (value) => value.toMap(),
          ),
      'context': ?context,
      'dockerfile': ?dockerfile,
      'network': ?network,
      'platform': ?platform,
      'target': ?target,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addHosts: pulumi.decodeOptionalInput(
        map['addHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      builderVersion: pulumi.decodeEnumOptionalInput(
        map['builderVersion'],
        BuilderVersion.fromValue,
      ),
      cacheFrom: pulumi.decodeOptionalObjectInput(
        map['cacheFrom'],
        CacheFrom.fromMap,
      ),
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      dockerfile: pulumi.decodeOptionalInput(
        map['dockerfile'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
    );
  }
}
