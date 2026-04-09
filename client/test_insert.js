import { createClient } from '@supabase/supabase-js';
import fs from 'fs';

const SUPABASE_URL = 'https://zxhchqsgblydaiajftif.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inp4aGNocXNnYmx5ZGFpYWpmdGlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzUyNTA5OTYsImV4cCI6MjA5MDgyNjk5Nn0.gyZrqzdwGYaC2HA2wV6C0mmHu7PPPqOgbBfxKrR-JP8';

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

async function testInsert() {
  console.log("Testing insert...");
  // Try inserting a dummy pack
  const { data, error } = await supabase.from('quiz_packs').insert([{
    title: 'Test Pack',
    description: 'Test',
    category: 'Test',
    question_count: 0
  }]).select('*');
  
  if (error) {
    console.error("Error inserting:", error.message);
  } else {
    console.log("Success:", data);
    
    // delete it
    if (data && data.length > 0) {
       await supabase.from('quiz_packs').delete().eq('id', data[0].id);
    }
  }
}

testInsert();
