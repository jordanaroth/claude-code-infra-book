# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

moved {
  from = aws_vpc.main
  to   = module.network.aws_vpc.main
}

moved {
  from = aws_subnet.private[0]
  to   = module.network.aws_subnet.private[0]
}

moved {
  from = aws_subnet.private[1]
  to   = module.network.aws_subnet.private[1]
}

moved {
  from = aws_subnet.private[2]
  to   = module.network.aws_subnet.private[2]
}
