output "public_vm_ip" {
  value = aws_instance.public.public_ip
}

output "math_worker_vm_ip" {
  value = aws_instance.math_worker.private_ip
}