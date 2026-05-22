






block_t op1(const block_t A, const block_t B, const block_t C)
{
  return ((A & C) | (A & B) | (B & C)) & ~ (A & (B & C); 
}