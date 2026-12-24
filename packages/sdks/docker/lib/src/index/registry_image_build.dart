// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'registry_image_build_auth_config.dart';
import 'registry_image_build_secret.dart';
import 'registry_image_build_ulimit.dart';

class const RegistryImageBuild({
  /// A list of additional build contexts. Only supported when using a buildx builder. Example: `["name=path", "src = https://example.org"}`. Please see https://docs.docker.com/reference/cli/docker/buildx/build/#build-context for more information.
  final pulumi.Input<List<String>?>? additionalContexts,

  /// The configuration for the authentication
  final pulumi.Input<List<RegistryImageBuildAuthConfig>?>? authConfigs,

  /// Pairs for build-time variables in the form of `ENDPOINT : "https://example.com"`
  final pulumi.Input<Map<String, String>?>? buildArgs,

  /// BuildID is an optional identifier that can be passed together with the build request. The same identifier can be used to gracefully cancel the build with the cancel request.
  final pulumi.Input<String?>? buildId,

  /// Path to a file where the buildx log are written to. Only available when `builder` is set. If not set, no logs are available. The path is taken as is, so make sure to use a path that is available.
  final pulumi.Input<String?>? buildLogFile,

  /// The name of the buildx builder to use. If BUILDX_BUILDER environment variable is set, it will be used. If left empty, the provider tries to resolve to the default builder - which might not always work. If you are in Windows, the legacy builder is used.
  final pulumi.Input<String?>? builder,

  /// External cache sources (e.g., `user/app:cache`, `type=local,src=path/to/dir`). Only supported when using a buildx builder.
  final pulumi.Input<List<String>?>? cacheFroms,

  /// Cache export destinations (e.g., `user/app:cache`, `type=local,dest=path/to/dir`). Only supported when using a buildx builder.
  final pulumi.Input<List<String>?>? cacheTos,

  /// Optional parent cgroup for the container
  final pulumi.Input<String?>? cgroupParent,

  /// Value to specify the build context. Currently, only a `PATH` context is supported. You can use the helper function '${path.cwd}/context-dir'. This always refers to the local working directory, even when building images on remote hosts. Please see https://docs.docker.com/build/building/context/ for more information about build contexts.
  required final pulumi.Input<String> context,

  /// The length of a CPU period in microseconds
  final pulumi.Input<int?>? cpuPeriod,

  /// Microseconds of CPU time that the container can get in a CPU period
  final pulumi.Input<int?>? cpuQuota,

  /// CPUs in which to allow execution (e.g., `0-3`, `0`, `1`)
  final pulumi.Input<String?>? cpuSetCpus,

  /// MEMs in which to allow execution (`0-3`, `0`, `1`)
  final pulumi.Input<String?>? cpuSetMems,

  /// CPU shares (relative weight)
  final pulumi.Input<int?>? cpuShares,

  /// Name of the Dockerfile. Defaults to `Dockerfile`.
  final pulumi.Input<String?>? dockerfile,

  /// A list of hostnames/IP mappings to add to the container’s /etc/hosts file. Specified in the form ["hostname:IP"]
  final pulumi.Input<List<String>?>? extraHosts,

  /// Always remove intermediate containers
  final pulumi.Input<bool?>? forceRemove,

  /// Isolation represents the isolation technology of a container. The supported values are
  final pulumi.Input<String?>? isolation,

  /// Set metadata for an image
  final pulumi.Input<Map<String, String>?>? label,

  /// User-defined key/value metadata
  final pulumi.Input<Map<String, String>?>? labels,

  /// Set memory limit for build
  final pulumi.Input<int?>? memory,

  /// Total memory (memory + swap), -1 to enable unlimited swap
  final pulumi.Input<int?>? memorySwap,

  /// Set the networking mode for the RUN instructions during build
  final pulumi.Input<String?>? networkMode,

  /// Do not use the cache when building the image
  final pulumi.Input<bool?>? noCache,

  /// Set the target platform for the build. Defaults to `GOOS/GOARCH`. For more information see the [docker documentation](https://github.com/docker/buildx/blob/master/docs/reference/buildx.md#-set-the-target-platforms-for-the-build---platform)
  final pulumi.Input<String?>? platform,

  /// Set provenance attestation for the build. BuildKit v0.11+ adds provenance attestations by default, which creates OCI image manifests that some registries (like AWS Lambda) don't support. Set to `false` to disable. Valid values: `false`, `true`, `min`, `max`, `mode=min`, `mode=max`, or a full provenance specification. Only available when using a buildx builder.
  final pulumi.Input<String?>? provenance,

  /// Attempt to pull the image even if an older image exists locally
  final pulumi.Input<bool?>? pullParent,

  /// A Git repository URI or HTTP/HTTPS context URI. Will be ignored if `builder` is set.
  final pulumi.Input<String?>? remoteContext,

  /// Remove intermediate containers after a successful build. Defaults to `true`.
  final pulumi.Input<bool?>? remove,

  /// Set SBOM (Software Bill of Materials) attestation for the build. Set to `false` to disable. Valid values: `false`, `true`, or a full SBOM specification. Only available when using a buildx builder.
  final pulumi.Input<String?>? sbom,

  /// Set build-time secrets. Only available when you use a buildx builder.
  final pulumi.Input<List<RegistryImageBuildSecret>?>? secrets,

  /// The security options
  final pulumi.Input<List<String>?>? securityOpts,

  /// Set an ID for the build session
  final pulumi.Input<String?>? sessionId,

  /// Size of /dev/shm in bytes. The size must be greater than 0
  final pulumi.Input<int?>? shmSize,

  /// If true the new layers are squashed into a new image with a single new layer
  final pulumi.Input<bool?>? squash,

  /// Suppress the build output and print image ID on success
  final pulumi.Input<bool?>? suppressOutput,

  /// Name and optionally a tag in the 'name:tag' format
  final pulumi.Input<List<String>?>? tags,

  /// Set the target build stage to build
  final pulumi.Input<String?>? target,

  /// Configuration for ulimits
  final pulumi.Input<List<RegistryImageBuildUlimit>?>? ulimits,

  /// Force using the legacy Docker builder for image builds, even if buildx/buildkit would be available.
  final pulumi.Input<bool?>? useLegacyBuilder,

  /// Version of the underlying builder to use
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalContexts': ?additionalContexts,
      'authConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryImageBuildAuthConfig>,
            List<Map<String, dynamic>>
          >(
            authConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryImageBuildAuthConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'buildArgs': ?buildArgs,
      'buildId': ?buildId,
      'buildLogFile': ?buildLogFile,
      'builder': ?builder,
      'cacheFroms': ?cacheFroms,
      'cacheTos': ?cacheTos,
      'cgroupParent': ?cgroupParent,
      'context': context,
      'cpuPeriod': ?cpuPeriod,
      'cpuQuota': ?cpuQuota,
      'cpuSetCpus': ?cpuSetCpus,
      'cpuSetMems': ?cpuSetMems,
      'cpuShares': ?cpuShares,
      'dockerfile': ?dockerfile,
      'extraHosts': ?extraHosts,
      'forceRemove': ?forceRemove,
      'isolation': ?isolation,
      'label': ?label,
      'labels': ?labels,
      'memory': ?memory,
      'memorySwap': ?memorySwap,
      'networkMode': ?networkMode,
      'noCache': ?noCache,
      'platform': ?platform,
      'provenance': ?provenance,
      'pullParent': ?pullParent,
      'remoteContext': ?remoteContext,
      'remove': ?remove,
      'sbom': ?sbom,
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryImageBuildSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryImageBuildSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'securityOpts': ?securityOpts,
      'sessionId': ?sessionId,
      'shmSize': ?shmSize,
      'squash': ?squash,
      'suppressOutput': ?suppressOutput,
      'tags': ?tags,
      'target': ?target,
      'ulimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<RegistryImageBuildUlimit>,
            List<Map<String, dynamic>>
          >(
            ulimits,
            (value) =>
                pulumi.Input.encodeList<
                  RegistryImageBuildUlimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'useLegacyBuilder': ?useLegacyBuilder,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalContexts: pulumi.decodeOptionalInput(
        map['additionalContexts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      authConfigs: pulumi.decodeOptionalInput(
        map['authConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          RegistryImageBuildAuthConfig.fromMap,
        ),
      ),
      buildArgs: pulumi.decodeOptionalInput(
        map['buildArgs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      buildId: pulumi.decodeOptionalInput(map['buildId'], pulumi.decodeString),
      buildLogFile: pulumi.decodeOptionalInput(
        map['buildLogFile'],
        pulumi.decodeString,
      ),
      builder: pulumi.decodeOptionalInput(map['builder'], pulumi.decodeString),
      cacheFroms: pulumi.decodeOptionalInput(
        map['cacheFroms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cacheTos: pulumi.decodeOptionalInput(
        map['cacheTos'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cgroupParent: pulumi.decodeOptionalInput(
        map['cgroupParent'],
        pulumi.decodeString,
      ),
      context: pulumi.decodeInput(map['context'], pulumi.decodeString),
      cpuPeriod: pulumi.decodeOptionalInput(map['cpuPeriod'], pulumi.decodeInt),
      cpuQuota: pulumi.decodeOptionalInput(map['cpuQuota'], pulumi.decodeInt),
      cpuSetCpus: pulumi.decodeOptionalInput(
        map['cpuSetCpus'],
        pulumi.decodeString,
      ),
      cpuSetMems: pulumi.decodeOptionalInput(
        map['cpuSetMems'],
        pulumi.decodeString,
      ),
      cpuShares: pulumi.decodeOptionalInput(map['cpuShares'], pulumi.decodeInt),
      dockerfile: pulumi.decodeOptionalInput(
        map['dockerfile'],
        pulumi.decodeString,
      ),
      extraHosts: pulumi.decodeOptionalInput(
        map['extraHosts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      forceRemove: pulumi.decodeOptionalInput(
        map['forceRemove'],
        pulumi.decodeBool,
      ),
      isolation: pulumi.decodeOptionalInput(
        map['isolation'],
        pulumi.decodeString,
      ),
      label: pulumi.decodeOptionalInput(
        map['label'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      memorySwap: pulumi.decodeOptionalInput(
        map['memorySwap'],
        pulumi.decodeInt,
      ),
      networkMode: pulumi.decodeOptionalInput(
        map['networkMode'],
        pulumi.decodeString,
      ),
      noCache: pulumi.decodeOptionalInput(map['noCache'], pulumi.decodeBool),
      platform: pulumi.decodeOptionalInput(
        map['platform'],
        pulumi.decodeString,
      ),
      provenance: pulumi.decodeOptionalInput(
        map['provenance'],
        pulumi.decodeString,
      ),
      pullParent: pulumi.decodeOptionalInput(
        map['pullParent'],
        pulumi.decodeBool,
      ),
      remoteContext: pulumi.decodeOptionalInput(
        map['remoteContext'],
        pulumi.decodeString,
      ),
      remove: pulumi.decodeOptionalInput(map['remove'], pulumi.decodeBool),
      sbom: pulumi.decodeOptionalInput(map['sbom'], pulumi.decodeString),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryImageBuildSecret.fromMap),
      ),
      securityOpts: pulumi.decodeOptionalInput(
        map['securityOpts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sessionId: pulumi.decodeOptionalInput(
        map['sessionId'],
        pulumi.decodeString,
      ),
      shmSize: pulumi.decodeOptionalInput(map['shmSize'], pulumi.decodeInt),
      squash: pulumi.decodeOptionalInput(map['squash'], pulumi.decodeBool),
      suppressOutput: pulumi.decodeOptionalInput(
        map['suppressOutput'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      ulimits: pulumi.decodeOptionalInput(
        map['ulimits'],
        (value) =>
            pulumi.decodeObjectList(value, RegistryImageBuildUlimit.fromMap),
      ),
      useLegacyBuilder: pulumi.decodeOptionalInput(
        map['useLegacyBuilder'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
