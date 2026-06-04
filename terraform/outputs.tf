output "instance_id" {
  value = aws_instance.minecraft.id
}

output "public_ip" {
  value = aws_instance.minecraft.public_ip
}

output "public_dns" {
  value = aws_instance.minecraft.public_dns
}

output "ssh_command" {
  value = "ssh -i ${var.private_key_path} ${var.ssh_user}@${aws_instance.minecraft.public_ip}"
}

output "minecraft_connect_address" {
  value = "${aws_instance.minecraft.public_ip}:25565"
}

output "nmap_command" {
  value = "nmap -sV -Pn -p T:25565 ${aws_instance.minecraft.public_ip}"
}

output "grafana_access_command" {
  description = "Grafana is not publicly exposed. Run this to open it via SSH tunnel + kubectl port-forward, then browse to http://localhost:3000"
  value       = "ssh -i ${var.private_key_path} -L 3000:localhost:3000 ${var.ssh_user}@${aws_instance.minecraft.public_ip} 'KUBECONFIG=/etc/rancher/k3s/k3s.yaml kubectl port-forward svc/kube-prometheus-stack-grafana 3000:80 -n monitoring'"
}