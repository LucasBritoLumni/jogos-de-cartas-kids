<!--
This README describes the package. If you publish this package to pub.dev,
this README's contents appear on the landing page for your package.

For information about how to write a good package README, see the guide for
[writing package pages](https://dart.dev/tools/pub/writing-package-pages).

For general information about developing packages, see the Dart guide for
[creating packages](https://dart.dev/guides/libraries/create-packages)
and the Flutter guide for
[developing packages and plugins](https://flutter.dev/to/develop-packages).
-->

# Payment Module - Flutter

Um módulo reutilizável para gerenciar assinaturas e compras in-app em aplicativos Flutter, suportando tanto Google Play quanto App Store.

## Índice

- [Payment Module - Flutter](#payment-module---flutter)
  - [Índice](#índice)
  - [Instalação](#instalação)
  - [Configuração Inicial](#configuração-inicial)
    - [Configuração nas Lojas](#configuração-nas-lojas)
      - [Google Play Console](#google-play-console)
      - [App Store Connect](#app-store-connect)
      - [Considerações Importantes](#considerações-importantes)
    - [Android (Google Play)](#android-google-play)
    - [iOS (App Store)](#ios-app-store)
  - [Utilização](#utilização)
    - [Inicialização do Módulo](#inicialização-do-módulo)
    - [Obtendo Planos de Assinatura](#obtendo-planos-de-assinatura)
    - [Realizando uma Assinatura](#realizando-uma-assinatura)
    - [Restaurando Compras](#restaurando-compras)
    - [Verificando Status da Assinatura](#verificando-status-da-assinatura)
    - [Monitorando Eventos](#monitorando-eventos)
      - [Eventos de Resultado de Compra](#eventos-de-resultado-de-compra)
      - [Eventos de Status de Assinatura](#eventos-de-status-de-assinatura)
      - [Eventos de Atualização de Planos](#eventos-de-atualização-de-planos)
  - [Exemplo Completo](#exemplo-completo)
  - [Configuração das Lojas](#configuração-das-lojas)
    - [Google Play Store](#google-play-store)
    - [Apple App Store](#apple-app-store)
  - [Licença](#licença)

## Instalação

Adicione o módulo ao seu arquivo `pubspec.yaml`:

```yaml
dependencies:
  payment_module:
    git:
      url: https://github.com/seu-usuario/payment_module.git
      ref: main
```

Ou, se estiver usando como um pacote local:

```yaml
dependencies:
  payment_module:
    path: ../payment_module
```

## Configuração Inicial

### Configuração nas Lojas

#### Google Play Console

1. Acesse o [Google Play Console](https://play.google.com/console)
2. Selecione seu aplicativo
3. No menu lateral, vá em "Monetização" > "Produtos" > "Assinaturas"
4. Clique em "Criar assinatura"
5. Configure cada plano de assinatura:
   - Nome do produto
   - ID do produto (deve corresponder ao `storeProductId` no código)
   - Preço base
   - Período de assinatura (mensal, trimestral, semestral, anual)
   - Período de teste gratuito (opcional)
   - Descrição do produto
   - Imagens promocionais
   - Política de cancelamento
   - Termos de serviço

6. Configure as opções de assinatura:
   - Defina o período de carência
   - Configure a política de renovação
   - Defina as regras de upgrade/downgrade
   - Configure as notificações de expiração

7. Configure a conta de desenvolvedor:
   - Adicione uma conta de pagamento
   - Configure as informações fiscais
   - Defina as taxas de comissão

8. Para testes:
   - Configure contas de teste
   - Use o ambiente de sandbox
   - Não use contas reais durante os testes

#### App Store Connect

1. Acesse o [App Store Connect](https://appstoreconnect.apple.com)
2. Selecione seu aplicativo
3. Vá em "Recursos do App" > "Compras no app"
4. Clique em "+" para adicionar uma nova assinatura
5. Configure cada plano de assinatura:
   - Nome do produto
   - ID do produto (deve corresponder ao `storeProductId` no código)
   - Preço base
   - Período de assinatura
   - Período de teste gratuito (opcional)
   - Descrição do produto
   - Screenshots promocionais
   - Política de cancelamento
   - Termos de serviço

6. Configure as opções de assinatura:
   - Defina o período de carência
   - Configure a política de renovação
   - Defina as regras de upgrade/downgrade
   - Configure as notificações de expiração

7. Configure a conta de desenvolvedor:
   - Adicione uma conta de pagamento
   - Configure as informações fiscais
   - Defina as taxas de comissão

8. Para testes:
   - Configure usuários sandbox
   - Use o ambiente de sandbox
   - Não use contas reais durante os testes

#### Considerações Importantes

1. **IDs dos Produtos**:
   - Mantenha consistência entre as lojas
   - Use um padrão de nomenclatura claro
   - Documente todos os IDs utilizados

2. **Preços**:
   - Considere as taxas de cada loja
   - Mantenha preços similares entre as plataformas
   - Configure preços para diferentes regiões

3. **Períodos de Teste**:
   - Configure períodos de teste adequados
   - Documente os períodos de teste
   - Teste todos os cenários de assinatura

4. **Documentação**:
   - Mantenha documentação atualizada
   - Registre todas as configurações
   - Documente processos de teste

5. **Conformidade**:
   - Siga as diretrizes de cada loja
   - Mantenha políticas de privacidade atualizadas
   - Cumpra requisitos legais de cada região


### Android (Google Play)

Para configurar o Android, adicione as permissões necessárias ao arquivo `AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="com.android.vending.BILLING" />
```

### iOS (App Store)

Para o iOS, você precisa fazer as seguintes configurações:

1. Adicione a capacidade de compras in-app no Xcode:
   - Abra o projeto no Xcode
   - Selecione o target do seu app
   - Vá para a aba "Signing & Capabilities"
   - Clique no botão "+" e adicione "In-App Purchase"

2. Configure os produtos na App Store Connect:
   - Acesse https://appstoreconnect.apple.com
   - Vá para "Meus Apps" > Seu App > "Recursos do App"
   - Na seção "Compras no app", adicione seus produtos
   - Configure o tipo como "Assinatura Auto-Renovável"
   - Defina preços e períodos de teste se necessário
   - Preencha todas as informações necessárias

3. Certifique-se de ter um contrato de desenvolvedor válido e ativo

4. Para testes em desenvolvimento:
   - Configure usuários sandbox no App Store Connect
   - Use estes usuários para testar as compras
   - Não use usuários reais durante os testes

5. Para StoreKit Testing (opcional):
   - No Xcode 12+, você pode usar o StoreKit Testing
   - Crie um arquivo de configuração StoreKit
   - Configure produtos de teste localmente

## Utilização

### Inicialização do Módulo

Antes de usar o módulo, é necessário inicializá-lo com os planos de assinatura disponíveis no seu aplicativo:

```dart
import 'package:payment_module/payment_module.dart';

Future<void> initPaymentModule() async {
  // Criar os planos de assinatura
  final List<SubscriptionPlanModel> plans = [
    SubscriptionPlanModel(
      id: 'premium_mensal',
      title: 'Plano Premium Mensal',
      description: 'Acesso a todos os recursos premium por um mês',
      displayPrice: 'R$ 19,90', // Será atualizado com o preço real da loja
      rawPrice: 19.90,
      type: SubscriptionType.monthly,
      storeProductId: 'com.seuapp.premium_mensal', // ID do produto na loja
      features: ['Recurso 1', 'Recurso 2', 'Recurso 3'],
      trialPeriodDays: 7,
    ),
    SubscriptionPlanModel(
      id: 'premium_anual',
      title: 'Plano Premium Anual',
      description: 'Acesso a todos os recursos premium por um ano',
      displayPrice: 'R$ 199,90', // Será atualizado com o preço real da loja
      rawPrice: 199.90,
      type: SubscriptionType.annual,
      storeProductId: 'com.seuapp.premium_anual', // ID do produto na loja
      features: ['Recurso 1', 'Recurso 2', 'Recurso 3', 'Desconto anual'],
      trialPeriodDays: 7,
    ),
  ];

  // Inicializar o módulo
  final bool initialized = await PaymentModule().initialize(
    subscriptionPlans: plans,
  );
  
  if (initialized) {
    print('Módulo de pagamento inicializado com sucesso!');
  } else {
    print('Falha ao inicializar o módulo de pagamento.');
  }
}
```

### Obtendo Planos de Assinatura

Após a inicialização, você pode obter os planos com os preços atualizados das lojas:

```dart
Future<void> obterPlanos() async {
  try {
    // Obter planos atualizados com preços das lojas
    final planos = await PaymentModule().getAvailablePlans();
    
    for (final plano in planos) {
      print('${plano.title}: ${plano.displayPrice}');
    }
  } catch (e) {
    print('Erro ao obter planos: $e');
  }
}
```

### Realizando uma Assinatura

Para iniciar o processo de assinatura:

```dart
Future<void> assinar(String planoId) async {
  try {
    await PaymentModule().subscribe(planoId);
    // O resultado da assinatura será recebido pelo stream purchaseResultStream
  } catch (e) {
    print('Erro ao iniciar processo de assinatura: $e');
  }
}
```

### Restaurando Compras

Para restaurar compras anteriores:

```dart
Future<void> restaurarCompras() async {
  try {
    await PaymentModule().restorePurchases();
    // O resultado da restauração será recebido pelo stream purchaseResultStream
  } catch (e) {
    print('Erro ao restaurar compras: $e');
  }
}
```

### Verificando Status da Assinatura

Para verificar o status atual da assinatura:

```dart
Future<void> verificarStatusAssinatura() async {
  try {
    final status = await PaymentModule().getSubscriptionStatus();
    print('Status da assinatura: ${status.message}');
  } catch (e) {
    print('Erro ao verificar status da assinatura: $e');
  }
}
```

### Monitorando Eventos

#### Eventos de Resultado de Compra

Monitore os eventos de resultado das compras/assinaturas:

```dart
void monitorarEventosCompra() {
  PaymentModule().purchaseResultStream.listen((resultado) {
    if (resultado.success) {
      print('Compra realizada com sucesso: ${resultado.message}');
      // Atualizar UI ou realizar ações adicionais em caso de sucesso
    } else {
      print('Falha na compra: ${resultado.message}');
      // Mostrar mensagem de erro ou tentar novamente
    }
  });
}
```

#### Eventos de Status de Assinatura

Monitore mudanças no status da assinatura:

```dart
void monitorarStatusAssinatura() {
  PaymentModule().subscriptionStatusStream.listen((status) {
    print('Status da assinatura atualizado: ${status.message}');
    
    switch (status) {
      case SubscriptionStatus.active:
        // Mostrar recursos premium
        break;
      case SubscriptionStatus.expired:
        // Mostrar opções para renovar
        break;
      case SubscriptionStatus.notSubscribed:
        // Mostrar opções para assinar
        break;
      default:
        // Tratar outros estados
        break;
    }
  });
}
```

#### Eventos de Atualização de Planos

Monitore atualizações nos planos disponíveis:

```dart
void monitorarAtualizacaoPlanos() {
  PaymentModule().plansStream.listen((planos) {
    print('Lista de planos atualizada!');
    // Atualizar UI com novos planos
  });
}
```

## Exemplo Completo

Aqui está um exemplo completo de como usar o módulo em um aplicativo Flutter:

```dart
import 'package:flutter/material.dart';
import 'package:payment_module/payment_module.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar o módulo
  await initPaymentModule();
  
  runApp(MyApp());
}

Future<void> initPaymentModule() async {
  final List<SubscriptionPlanModel> plans = [
    SubscriptionPlanModel(
      id: 'premium_mensal',
      title: 'Plano Premium Mensal',
      description: 'Acesso a todos os recursos premium por um mês',
      displayPrice: 'R$ 19,90',
      rawPrice: 19.90,
      type: SubscriptionType.monthly,
      storeProductId: 'com.seuapp.premium_mensal',
      features: ['Recurso 1', 'Recurso 2', 'Recurso 3'],
    ),
    SubscriptionPlanModel(
      id: 'premium_anual',
      title: 'Plano Premium Anual',
      description: 'Acesso a todos os recursos premium por um ano',
      displayPrice: 'R$ 199,90',
      rawPrice: 199.90,
      type: SubscriptionType.annual,
      storeProductId: 'com.seuapp.premium_anual',
      features: ['Recurso 1', 'Recurso 2', 'Recurso 3', 'Desconto anual'],
    ),
  ];

  await PaymentModule().initialize(subscriptionPlans: plans);
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Assinaturas',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: AssinaturaScreen(),
    );
  }
}

class AssinaturaScreen extends StatefulWidget {
  @override
  _AssinaturaScreenState createState() => _AssinaturaScreenState();
}

class _AssinaturaScreenState extends State<AssinaturaScreen> {
  List<SubscriptionPlanModel> _planos = [];
  SubscriptionStatus _status = SubscriptionStatus.unknown;
  String _mensagem = '';
  bool _carregando = true;

  @override
  void initState() {
    super.initState();
    _carregarDados();
    _configurarListeners();
  }

  Future<void> _carregarDados() async {
    try {
      setState(() {
        _carregando = true;
      });
      
      final planos = await PaymentModule().getAvailablePlans();
      final status = await PaymentModule().getSubscriptionStatus();
      
      setState(() {
        _planos = planos;
        _status = status;
        _carregando = false;
      });
    } catch (e) {
      setState(() {
        _mensagem = 'Erro ao carregar dados: $e';
        _carregando = false;
      });
    }
  }

  void _configurarListeners() {
    PaymentModule().purchaseResultStream.listen((resultado) {
      setState(() {
        _mensagem = resultado.message;
      });
      
      if (resultado.success) {
        // Mostrar diálogo de sucesso
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text('Sucesso!'),
            content: Text(resultado.message),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text('OK'),
              ),
            ],
          ),
        );
      }
    });
    
    PaymentModule().subscriptionStatusStream.listen((status) {
      setState(() {
        _status = status;
      });
    });
  }

  Future<void> _assinar(String planoId) async {
    try {
      setState(() {
        _mensagem = 'Iniciando processo de assinatura...';
      });
      
      await PaymentModule().subscribe(planoId);
    } catch (e) {
      setState(() {
        _mensagem = 'Erro ao assinar: $e';
      });
    }
  }

  Future<void> _restaurarCompras() async {
    try {
      setState(() {
        _mensagem = 'Restaurando compras anteriores...';
      });
      
      await PaymentModule().restorePurchases();
    } catch (e) {
      setState(() {
        _mensagem = 'Erro ao restaurar compras: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Assinaturas'),
      ),
      body: _carregando
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Status: ${_status.message}',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  if (_mensagem.isNotEmpty) ...[
                    Container(
                      padding: EdgeInsets.all(8),
                      color: Colors.grey[200],
                      child: Text(_mensagem),
                    ),
                    SizedBox(height: 16),
                  ],
                  Text(
                    'Planos Disponíveis:',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  Expanded(
                    child: _planos.isEmpty
                        ? Center(child: Text('Nenhum plano disponível'))
                        : ListView.builder(
                            itemCount: _planos.length,
                            itemBuilder: (context, index) {
                              final plano = _planos[index];
                              return Card(
                                elevation: 2,
                                margin: EdgeInsets.only(bottom: 16),
                                child: Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        plano.title,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 8),
                                      Text(plano.description),
                                      SizedBox(height: 8),
                                      Text(
                                        'Preço: ${plano.displayPrice}',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      SizedBox(height: 16),
                                      if (plano.features.isNotEmpty) ...[
                                        Text(
                                          'Recursos:',
                                          style: TextStyle(fontWeight: FontWeight.bold),
                                        ),
                                        SizedBox(height: 8),
                                        ...plano.features.map((feature) => Padding(
                                              padding: const EdgeInsets.only(bottom: 4),
                                              child: Row(
                                                children: [
                                                  Icon(Icons.check, size: 16),
                                                  SizedBox(width: 8),
                                                  Text(feature),
                                                ],
                                              ),
                                            )),
                                        SizedBox(height: 16),
                                      ],
                                      SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          onPressed: () => _assinar(plano.id),
                                          child: Text('Assinar'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: _restaurarCompras,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey,
          ),
          child: Text('Restaurar Compras Anteriores'),
        ),
      ),
    );
  }
}

## Configuração das Lojas

### Google Play Store

1. Acesse o [Google Play Console](https://play.google.com/console)
2. Vá para a seção "Monetização" > "Produtos" > "Assinaturas"
3. Crie uma nova assinatura:
   - Preencha o ID do produto (deve corresponder ao `storeProductId` usado no código)
   - Defina o preço, período de cobrança e outras configurações
   - Configure períodos de teste gratuito, se necessário
   - Publique a assinatura

### Apple App Store

1. Acesse o [App Store Connect](https://appstoreconnect.apple.com)
2. Vá para o seu app > "Recursos" > "Compras no App"
3. Crie uma nova compra no app:
   - Selecione "Assinatura Auto-Renovável"
   - Preencha o ID do produto (deve corresponder ao `storeProductId` usado no código)
   - Configure nível, duração, preço e outros detalhes
   - Configure períodos de teste gratuito, se necessário
   - Envie para revisão

## Licença

Este módulo é distribuído sob a licença MIT. Veja o arquivo LICENSE para mais detalhes.
