# O Reino da Minha Princesa

Protótipo inicial cooperativo para Roblox, escrito em Luau.

## O que já funciona (versão 2)
- Castelo branco com quatro torres e LEDs vermelhos.
- Praça de chegada com ponto de spawn.
- Jardim com rosas coloridas.
- Iluminação noturna rosada e placa de boas-vindas.

## O que já funciona
- Lista central com os 27 pedidos da princesa.
- Quadro de desejos na área inicial.
- Livro colecionável com `ProximityPrompt`.
- Ao pegar o livro, o desejo "Livros" é marcado como concluído.
- Interface mostra progresso e atualiza para todos os jogadores do servidor.
- Progresso compartilhado durante a sessão (ainda não é salvo entre sessões).

## Estrutura
- `src/ReplicatedStorage/Modules/WishList.lua`: catálogo dos desejos.
- `src/ServerScriptService/KingdomServer.server.lua`: cria remotes, quadro, livro e controla progresso.
- `src/StarterPlayer/StarterPlayerScripts/KingdomUI.client.lua`: interface do jogador.
- `default.project.json`: configuração para importar com Rojo em um computador.

## Importante sobre Android
O Roblox Studio oficial não tem versão nativa para Android. Pelo celular, você pode criar o repositório, editar os arquivos e versionar pelo Termux. Para colocar os scripts dentro de uma experiência Roblox e testar/publicar, será necessário Roblox Studio em Windows/macOS (local ou remoto) e, opcionalmente, Rojo.

## Instalação no Roblox Studio (quando tiver acesso a um computador)
1. Crie uma experiência nova no Roblox Studio.
2. Crie as pastas/objetos conforme a estrutura em `default.project.json`, ou use Rojo para sincronizar.
3. Coloque `WishList.lua` em `ReplicatedStorage > Modules` como `ModuleScript`.
4. Coloque `KingdomServer.server.lua` em `ServerScriptService` como `Script`.
5. Coloque `KingdomUI.client.lua` em `StarterPlayer > StarterPlayerScripts` como `LocalScript`.
6. Clique em Play. Um livro aparecerá perto do ponto inicial; aproxime-se e use o prompt para coletá-lo.
7. Abra a janela Output para verificar mensagens de erro.

## GitHub pelo Termux
Depois de criar um repositório vazio no GitHub chamado `o-reino-da-minha-princesa`, clone-o e copie estes arquivos para dentro dele:

```bash
pkg update && pkg upgrade
pkg install git
git config --global user.name "Seu nome"
git config --global user.email "seu-email-do-github"
git clone https://github.com/SEU_USUARIO/o-reino-da-minha-princesa.git
cd o-reino-da-minha-princesa
```

Copie o conteúdo desta pasta para o repositório clonado e execute:

```bash
git add .
git commit -m "chore: estrutura inicial do reino"
git push -u origin main
```

Se o Git pedir autenticação, use um token pessoal do GitHub no lugar da senha. Nunca compartilhe o token no chat nem o coloque nos arquivos do projeto.

## Próximas etapas
1. Construir o castelo e a praça inicial.
2. Transformar os demais desejos em itens e missões reais.
3. Adicionar salvamento persistente com DataStore (feito no servidor).
4. Criar sistemas de pets, veículos, roupas e regiões.


## Atualização 3 — Veículos e montarias
- Três plataformas interativas aparecem na praça: unicórnio arco-íris, carro voador e XRE.
- O jogador usa o ProximityPrompt para receber sua montaria/veículo.
- Cada jogador recebe seu próprio veículo; gerar outro substitui o anterior.
- O assento usa controles padrão de VehicleSeat. O carro voador recebe impulso vertical simples ao acelerar.
- Protótipo inicial: física e aparência ainda serão refinadas no Roblox Studio.


## Atualização 4 — Ursinhos falantes e habitat do pinguim
- Jardim com três ursinhos interativos: Pudim, Algodão e Moranguinho.
- Ao interagir, cada ursinho mostra uma fala na tela e tem movimento suave de idle.
- Habitat gelado com piso, paredes de gelo, lago congelado, cristais e pinguim interativo.
- Visitar o pinguim conclui os desejos `penguin` e `penguin_room` na sessão.
- O progresso segue temporário até a implementação de DataStore.
