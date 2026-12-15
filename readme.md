<p align="center">
  <img src="source/TXT/icon.png" alt="SteamSH Logo" width="120">
</p>
  
# English

This is a terminal launcher entirely in `bash` that I made to help me use `SteamCMD` on a daily basis. If this helps you in any way, download it too.

With this update, I already see that SteamSH is usable on a daily basis.

To download or update automatically you can use:

```bash
curl -fsSL https://raw.githubusercontent.com/Thallysmml/SteamSH/main/installer.sh | bash
```

This is only possible thanks to tools like `UMU` and `Goldberg Emulator` (Both licenses are in the root directory).

ATTENTION:

1- This is not piracy, you need to own the game on Steam and have `SteamCMD` installed to be able to download games.
2- You might have issues running Windows games due to an `AppArmor` security restriction (`bwrap: setting up uid map: Permission denied`) on some operating systems that block the `UMU Launcher` container.

However, you can work around this and allow `AppArmor` to no longer have restrictions by running:

```bash
sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
```

This won't interfere with running native games, so it's optional, I didn't include it in the code so that it wouldn't be necessary to grant administrator permissions at any time by default.

Note: This command lasts until the next reboot. To make it permanent, create a file at `/etc/sysctl.d/99-umu.conf` containing `kernel.apparmor_restrict_unprivileged_userns=0`.

## Key Features

* **DRM-Free Experience:** Play your legally owned Steam games offline without needing the heavy official Steam client running in the background.
* **100% Pure Bash:** Ultra-lightweight with zero heavy GUI overhead.
* **CLI Arguments Support:** Launch games (`steamsh -p <appid>`), list your library (`steamsh -l`), and manage everything directly from the terminal without opening the interactive menu.
* **Desktop Integration:** Automatically creates `.desktop` shortcuts in your app menu and desktop, plus a global `steamsh` command in `~/.local/bin`.
* **Automated Mods & Goldberg Integration:** Batch-download Steam Workshop mods via `SteamCMD` and automatically configure them with `Goldberg Emulator`.
* **Linux Game Prefixes:** Organizes your Linux games in the `linuxprefix` folder at the root of `SteamSH`.

--------------------------------------------------------------------------------------------------------------------------------------

# Español

Este es un lanzador en la terminal totalmente en `bash` que hice para ayudarme a utilizar `SteamCMD` en el día a día. Si esto te ayuda de alguna forma, descárgalo también.

Con esta actualización ya veo que SteamSH es utilizable en el día a día.

Para descargar o actualizar automáticamente puedes usar:

```bash
curl -fsSL https://raw.githubusercontent.com/Thallysmml/SteamSH/main/installer.sh | bash
```

Esto solo es posible gracias a herramientas como `UMU` y `Goldberg Emulator` (Ambas licencias están en la raíz).

ATENCIÓN:

1- Esto no es piratería, necesitas tener el juego en Steam y tener `SteamCMD` instalado para poder descargar juegos.
2- Tal vez tengas problemas para ejecutar juegos de Windows debido a una restricción de seguridad de `AppArmor` (`bwrap: setting up uid map: Permission denied`) en algunos sistemas operativos que bloquean el contenedor de `UMU Launcher`.

Sin embargo, puedes sortearlo y permitir que `AppArmor` ya no tenga restricciones ejecutando:

```bash
sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
```

Esto no interferirá en la ejecución de juegos nativos, así que es opcional, no lo incluí en el código para que no sea necesario dar permisos de administrador en ningún momento por defecto.

Nota: Este comando es válido hasta el próximo reinicio. Para hacerlo permanente, crea un archivo en `/etc/sysctl.d/99-umu.conf` que contenga `kernel.apparmor_restrict_unprivileged_userns=0`.

## Características Principales

* **Experiencia DRM-Free:** Juega tus títulos de Steam adquiridos legalmente sin conexión y sin necesidad de ejecutar el pesado cliente oficial de Steam en segundo plano.
* **100% Bash Puro:** Ultraligero y sin la sobrecarga de interfaces gráficas pesadas.
* **Soporte de Argumentos CLI:** Lanza juegos (`steamsh -p <appid>`), lista tu biblioteca (`steamsh -l`) y gestiona todo directamente desde la terminal sin abrir el menú interactivo.
* **Integración con el Escritorio:** Crea automáticamente accesos directos `.desktop` en tu menú de aplicaciones y escritorio, además de un comando global `steamsh` en `~/.local/bin`.
* **Mods Automatizados e Integración con Goldberg:** Descarga mods de Steam Workshop por lotes a través de `SteamCMD` y configúralos automáticamente con `Goldberg Emulator`.
* **Prefijos de juegos de Linux:** Organiza tus juegos de Linux en la carpeta `linuxprefix` en la raíz de `SteamSH`.

--------------------------------------------------------------------------------------------------------------------------------------

# Portuguese

Isso é um launcher no terminal totalmente em `bash` que fiz para me ajudar a utilizar o `SteamCMD` no dia a dia. Se isso te ajudar de qualquer forma baixe também.

Com essa atualização eu já enxergo que o SteamSH é utilizável no dia a dia.

Para baixar ou atualizar automaticamente você pode usar:

```bash
curl -fsSL https://raw.githubusercontent.com/Thallysmml/SteamSH/main/installer.sh | bash
```

Isso aqui só é possível por conta de ferramentas como o `UMU` e o `Goldberg Emulator` (Ambas as licenças estão na raiz).

ATENÇÃO: 

1- Isso aqui não é pirataria, você precisa ter o jogo na Steam e ter o `SteamCMD` instalado pra conseguir baixar jogos.
2- Talvez você tenha problemas em executar jogos de Windows por conta de uma restrição de segurança do `AppArmor` (`bwrap: setting up uid map: Permission denied`) em alguns sistemas operacionais que bloqueiam o container do `UMU Launcher`.

Porém você pode contornar e permitir que o `AppArmor` não tenha mais restrição executando:

```bash
sudo sysctl -w kernel.apparmor_restrict_unprivileged_userns=0
```

Isso não vai atrapalhar a rodar jogos nativos, então é opcional, eu não incluí no código para que não seja necessário dar permissão de administrador hora nenhuma por padrão.

Nota: Esse comando vale até a próxima reinicialização. Para tornar permanente, crie um arquivo em `/etc/sysctl.d/99-umu.conf` contendo `kernel.apparmor_restrict_unprivileged_userns=0`.

## Principais Recursos

* **Experiência DRM-Free:** Jogue seus jogos originais da Steam offline sem precisar rodar o cliente oficial pesado em segundo plano.
* **100% Bash Puro:** Ultra-leve e sem o peso de interfaces gráficas pesadas.
* **Suporte a Argumentos CLI:** Inicie jogos (`steamsh -p <appid>`), liste sua biblioteca (`steamsh -l`) e gerencie tudo direto pelo terminal sem abrir o menu interativo.
* **Integração com o Desktop:** Cria automaticamente atalhos `.desktop` no seu menu de aplicativos e área de trabalho, além de um comando global `steamsh` em `~/.local/bin`.
* **Mods Automatizados e Integração com Goldberg:** Baixe mods da Oficina Steam em lote via `SteamCMD` e configure-os automaticamente com o `Goldberg Emulator`.
* **Prefixo de jogos Linux:** Organiza seus jogos Linux na pasta `linuxprefix` na raíz do `SteamSH`.

--------------------------------------------------------------------------------------------------------------------------------------

<p align="center">
  <img width="790" height="560" alt="demo" src="https://github.com/user-attachments/assets/8d1a3710-72c9-4c6f-9676-da6f55b0a103" />
  <br><br>
  <img width="790" height="560" alt="demo2" src="https://github.com/user-attachments/assets/4c81afda-68f2-43fa-8d8e-bf8956649ea0" />
</p>

dependencies: `SteamCMD`, `curl`, `python3`, `file`, `coreutils`.

Você provavelmente já tem tudo isso, exceto `SteamCMD`.

🇧🇷
