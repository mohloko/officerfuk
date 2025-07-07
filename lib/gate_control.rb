# gate_control.rb
require 'socket'

class GateController
  def initialize(address, model, device, relay)
    @address = address
    @model = model
    @device = device
    @relay = relay
    @tcp_socket = nil
  end

  def connect
    @tcp_socket = TCPSocket.new(@address, 9000)
    @tcp_socket.write('442859')
    response = @tcp_socket.recv(1024)
    puts "Initial connection response: #{response.inspect}"
    response
  rescue => e
    puts "Error connecting to #{@address}: #{e.message}"
    raise
  end

  def envia_comando(frame_hex)
    # Calculate frame size (2 hex chars = 1 byte)
    tam_frame = frame_hex.length / 2
    
    # Calculate checksum for frames larger than 2 bytes
    checksum = 0
    if tam_frame > 1
      (0...tam_frame).each do |i|
        byte_hex = frame_hex[i*2, 2]
        checksum += byte_hex.to_i(16)
      end
      # Include checksum in frame (2-digit hex)
      frame_hex += "%02X" % (checksum & 0xFF)
      tam_frame += 1
    end
    
    # Convert hex string to byte array
    frame_byte = []
    (0...tam_frame).each do |i|
      byte_hex = frame_hex[i*2, 2]
      frame_byte << byte_hex.to_i(16)
    end
    
    @tcp_socket.write('442859')
    # Send to TCP socket
    @tcp_socket.write(frame_byte.pack('C*'))
    response = @tcp_socket.recv(1024)
    puts "Received response: #{response.inspect}"
    response
  rescue => e
    puts "Error sending command: #{e.message}"
    raise
  end

  def activate_relay
    # Acionamento Relé 1 - RECEPTOR
    event = '01'
    frame = "#{@model}#{@device}#{@relay}#{event}"
    
    # Envio (Comando 13 - 0x00 + 0x0D + <tipo_disp> + <num_disp> + <num_saida> + <gera_evt> + <cs>)
    # Sem resposta do Guarita
    envia_comando('000D' + frame)
  end

  def execute
    connect
    result = activate_relay
    result
  ensure
    close_connection
  end

  def close_connection
    @tcp_socket&.close
    puts "Connection closed"
  end
end

# If called directly from command line
if __FILE__ == $0
  if ARGV.length != 4
    puts "Usage: ruby gate_control.rb <address> <model> <device> <relay>"
    puts "Example: ruby gate_control.rb 192.168.1.100 01 02 01"
    exit 1
  end
  
  address, model, device, relay = ARGV
  
  begin
    controller = GateController.new(address, model, device, relay)
    controller.execute
    puts "Gate control executed successfully"
  rescue => e
    puts "Error: #{e.message}"
    exit 1
  end
end
