# homebrew-anka-framework

Tap do Homebrew com o cask `anka`, que instala só o instalador `anka-setup`. O motor do framework não vem deste tap: o `anka-setup` o baixa depois do login.

## Instalar

```sh
brew tap anka-tech/anka-framework
brew install --cask anka-tech/anka-framework/anka
anka-setup
```

O Homebrew 6 ou mais novo não carrega cask de tap de terceiro sem confiança explícita. Instalar pelo nome completo, como acima, confia só neste cask. Para instalar pelo nome curto (`brew install anka`), rode antes `brew trust --cask anka-tech/anka-framework/anka`. Detalhes: <https://docs.brew.sh/Tap-Trust>.

## O que tem aqui

Só o manifesto `Casks/anka.rb`, atualizado pelo release. Não edite à mão: o próximo release sobrescreve.

Quem mexer no cask confere antes do push:

```sh
sh script/conferir
```
