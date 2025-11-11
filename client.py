import socket

client_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

server_ip = socket.gethostname()
port = 12345

client_socket.connect((server_ip, port))

print(f"Connected to server at {server_ip}:{port}")

while True:
    message = input("Clinet:")
    client_socket.send(message.encode())

    if message.lower == 'exit':
        print("Closing connection.")
        break
    reply = client_socket.recv(1024).decode()
    print(f"Received reply: {reply}")

client_socket.close()