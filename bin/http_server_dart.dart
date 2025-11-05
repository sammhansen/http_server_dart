import 'dart:io';

void handleRequests(HttpRequest request, HttpServer server) async {
  //   final meowPage = '''
  //     <html>
  //       <head>
  //         <title>Cats</title>
  //       </head>
  //     <body><p>We sell cats btw :3</p></body>
  //     </html>
  // ''';

  //   final notFoundPage = '''
  //     <html>
  //       <head>
  //         <title>Not Found</title>
  //       </head>
  //     <body><p>Dear esteemed customer, the cat you are looking for got adopted yesterday.</p></body>
  //     </html>
  // ''';

  //   final quitPage = '''
  //     <html>
  //       <head>
  //         <title>Quit</title>
  //       </head>
  //     <body><p>... closing page in 5 seconds</p></body>
  //     </html>
  // ''';

  final File homePageFile = File('./pages/index.html');
  final File meowPageFile = File('./pages/meow.html');
  final File notfoundPageFile = File('./pages/notfound.html');
  final File quitPageFile = File('./pages/quit.html');

  if (request.uri.toString() == '/') {
    print('serving home');
    if (await homePageFile.exists()) {
      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = ContentType.html
        ..write(await homePageFile.readAsString())
        ..close();
    } else {
      print('Couldnt find index.html');
      request.response.close();
    }
  } else if (request.uri.toString() == '/meow') {
    print('serving cats');
    if (await meowPageFile.exists()) {
      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = ContentType.html
        ..write(await meowPageFile.readAsString())
        ..close();
    } else {
      print('Couldnt find meow.html');
      request.response.close();
    }
  } else if (request.uri.toString() == '/quit') {
    print('serving quit');
    if (await quitPageFile.exists()) {
      request.response
        ..statusCode = HttpStatus.ok
        ..headers.contentType = ContentType.html
        ..write(await quitPageFile.readAsString())
        ..close();
    } else {
      print('Couldnt find quitpage.html');
      request.response.close();
    }

    await Future.delayed(Duration(seconds: 5));

    server.close();
  } else {
    print('serving not found');
    if (await notfoundPageFile.exists()) {
      request.response
        ..statusCode = HttpStatus.notFound
        ..headers.contentType = ContentType.html
        ..write(await notfoundPageFile.readAsString())
        ..close();
    } else {
      print('Couldnt find not found page');
      request.response.close();
    }
  }
}

Future<void> main() async {
  final addr = InternetAddress.loopbackIPv4;
  const int port = 8080;

  final server = await HttpServer.bind(addr, port);

  print('Server started on ${addr.address}/$port');

  await server.forEach((HttpRequest request) {
    handleRequests(request, server);
  });
}
