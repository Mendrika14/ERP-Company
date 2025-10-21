<?php

class AnnonceModel extends CI_Model
{
    public function loginUtilisateur($nom, $mot_de_passe)
    {
        $sql = "select id from utilisateur where email='$nom' and mot_de_passe='$mot_de_passe'";
        $id = $this->db->query($sql);
        return $id->row_array();
    }
    public function get_candidat_reussi(){
        $query = $this->db->query('select * from v_note');
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function get_candidat_echec(){
        $query = $this->db->query('select * from v_note where total<10');
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function insert_test_question($question, $reponse, $offre_id){
        $sql = "insert into questionnaire (question, reponse,offre_id) values ('".$question."', '".$reponse."','".$offre_id."')";
        try{
            $this->db->query($sql);
            return true;
        }catch(Exception ){
            return false;
        }
    }
    public function get_question($offre_id){
        $query = $this->db->query('select * from questionnaire where id='.$offre_id);
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function insert_reponse($utilisateur,$reponse,$questionnaire_id){
        for($i=0;$i<count($questionnaire_id);$i++){
            $sql = "insert into reponse_test (utilisateur_id,reponse,questionnaire_id ) values ('".$utilisateur."', '".$reponse[$i]."','".$questionnaire_id[$i]."')";
            $this->db->query($sql);
        }
    }
    public function get_reponse($utilisateur,$offre_id){
        $query = $this->db->query('select * from v_reponse_test where utilisateur_id='.$utilisateur.' and offre_id='.$offre_id);
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function get_point_qcm($utilisateur,$offre_id){
        $query = $this->db->query('select count(*) from v_qcm_juste where utilisateur_id='.$utilisateur.' and offre_id='.$offre_id);
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function get_offre_candidat($offre_id){
        $query = $this->db->query('select * from v_note_test where offre_id='.$offre_id);
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function get_offre(){
        $query = $this->db->query('select * from offre');
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function get_note_candidat($utilisateur,$offre_id){
        $query = $this->db->query('select * from v_note_test where utilisateur_id='.$utilisateur.' and offre_id='.$offre_id);
        $data = array(array());
        $i = 0;
        return $query->result_array();
    }
    public function insert_note($point,$utilisateur,$offre_id){
        $note=0;
        $note=$note+$point;
        $val=$this->get_point_qcm($utilisateur,$offre_id);
        foreach($val as $v){
            $note=$note+$v;
        }
        return $note/2;
    }


}
