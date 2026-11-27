{
  lib,
  stdenvNoCC,
}:
stdenvNoCC.mkDerivation {
  pname = "rime-shuangpin-fuzhuma";
  version = "1.0.10";

  src = ./.;

  installPhase = ''
    runHook preInstall

    rm -rf .github

    mv default.yaml moqi_suggested_default.yaml

    # 不用 cp -r：源文件权限是 444/555 混存，直接复制会把只读位带进 store。
    # 统一用 install -m644 落文件，再单独把目录权限规整成 755。
    mkdir -p "$out/share/rime-data"
    find . -type f \
      ! -name flake.nix ! -name flake.lock ! -name package.nix \
      -exec install -Dm644 {} "$out/share/rime-data/{}" \;
    find "$out/share/rime-data" -type d -exec chmod 755 {} +

    runHook postInstall
  '';

  meta = {
    description = "Rime 双拼辅助码方案数据（魔奇/雾凇，含词库与 schema）";
    homepage = "https://git.k174.dev/k/rime-shuangpin-fuzhuma";
    license = lib.licenses.mit;
    platforms = lib.platforms.all;
  };
}
