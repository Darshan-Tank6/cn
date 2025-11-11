# import socket

# server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

# host = '0.0.0.0'
# port = 12345

# server_socket.connect((host, port))

# server_socket.listen(1)
# print(f"Server is listening on {host}:{port}...")

# client_socket, client_address = server_socket.accept()
# print(f"Connection established with {client_address}")

# while True:
#     message = client_socket.recv(1024).decode()
#     if message.lower() == 'exit':
#         print("Closing connection.")
#         break
#     print(f"Received message: {message}")

#     reply = input("server: ")
#     client_socket.send(reply.encode())

# client_socket.close()
# server_socket.close()

import socket

# Create a TCP socket
server_socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)

# Get local machine name or use '0.0.0.0' to accept external connections
host = socket.gethostname()  # or use '0.0.0.0' for all interfaces
port = 12345  # Use any free port above 1024

# Bind the socket to the address and port
server_socket.bind((host, port))

# Listen for incoming connections
server_socket.listen(1)
print(f"Server is listening on {host}:{port}...")

# Accept a client connection
client_socket, client_address = server_socket.accept()
print(f"Connection established with {client_address}")

# Communication loop
while True:
    # Receive message from client
    message = client_socket.recv(1024).decode()
    if message.lower() == 'exit':
        print("Client disconnected.")
        break

    print(f"Client: {message}")

    # Send reply to client
    reply = input("Server: ")
    client_socket.send(reply.encode())

# Close the connection
client_socket.close()
server_socket.close()
