import 'package:pulumi/pulumi.dart' as pulumi;

/// The recovered Dockerfile directive used to construct this layer.
enum LayerDirective(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  directiveUnspecified("DIRECTIVE_UNSPECIFIED"),
  maintainer("MAINTAINER"),
  run("RUN"),
  cmd("CMD"),
  label("LABEL"),
  expose("EXPOSE"),
  env("ENV"),
  add("ADD"),
  copy("COPY"),
  entrypoint("ENTRYPOINT"),
  volume("VOLUME"),
  user("USER"),
  workdir("WORKDIR"),
  arg("ARG"),
  onbuild("ONBUILD"),
  stopsignal("STOPSIGNAL"),
  healthcheck("HEALTHCHECK"),
  shell("SHELL");

  static LayerDirective fromValue(String value) => switch (value) {
    "DIRECTIVE_UNSPECIFIED" => .directiveUnspecified,
    "MAINTAINER" => .maintainer,
    "RUN" => .run,
    "CMD" => .cmd,
    "LABEL" => .label,
    "EXPOSE" => .expose,
    "ENV" => .env,
    "ADD" => .add,
    "COPY" => .copy,
    "ENTRYPOINT" => .entrypoint,
    "VOLUME" => .volume,
    "USER" => .user,
    "WORKDIR" => .workdir,
    "ARG" => .arg,
    "ONBUILD" => .onbuild,
    "STOPSIGNAL" => .stopsignal,
    "HEALTHCHECK" => .healthcheck,
    "SHELL" => .shell,
    _ => throw ArgumentError('Unknown LayerDirective value: $value'),
  };
}
