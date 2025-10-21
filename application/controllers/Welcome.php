<?php
defined('BASEPATH') or exit('No direct script access allowed');

class Welcome extends CI_Controller
{
    public function index()
    {
        $this->load->view('welcome_message');
    }
    public function authentifier()
    {
    	$data["error"]='';
		if ($this->input->server('REQUEST_METHOD') == 'POST') {
			$nom = $this->input->post('email');
			$mot_de_passe = $this->input->post('mot_de_passe');
			$boutique = $this->AnnonceModel->loginUtilisateur($nom, $mot_de_passe);
			if(isset($boutique) && count($boutique)>0){
				$_SESSION["id"]=$boutique;
				redirect(site_url(""));
			}else{
				$data["error"]="Veuillez entrer un email correct et un mot de passe correct";
				$this->load->view('', $data);
			}
		}else{
			$this->load->view('', $data);
		}
    }
	public function send_email(){
        $loop=$this->AnnonceModel->get_candidat_reussi();
		foreach($loop as $ind){
            $from_email = "Mendrika.Raharivelo@gmail.com";
            $to_email = $this->input->post('email');
            $this->load->library('email');
            $this->email->from($from_email, 'Identification');
            $this->email->to($ind['email']);
            $this->email->subject('Send Email Codeigniter');
            if($ind['total']<10){
                $this->email->message("DESOLER VOUS N'ETES PAS PRIS");
            }
            else{
                $this->email->message("BONJOUR VOUS ETES PRIS");
            }
            if($this->email->send())
                $this->session->set_flashdata("email_sent","Congragulation Email Send Successfully.");
            else
                $this->session->set_flashdata("email_sent","You have encountered an error");
            $this->load->view('');    
        }
	}
    public function create_test(){
        for($i=0;$i<$this->input->post('nombre');$i++){
            $this->AnnonceModel->insert_test_question($this->input->post('Q'.$i),$this->input->post('R'.$i),$this->input->post('Offre'));
        }
        redirect('', 'location');    
    }
    public function test_adhession(){
        $data["data"] = $this->AnnonceModel->get_question($this->input->get('id'));
        $this->load->view('', $data);
    }
    public function response_of_test(){
        $question=array();
        $reponse=array();
        $nombre=($this->AnnonceModel->get_question($this->input->get('id')));
        for($a=0;$a<count($nombre);$a++){
            $question[$a]=$nombre[$a]['question'];
            $reponse[$a]=$this->input->post('R'.$a);
        }
        $this->AnnonceModel->insert_reponse($_SESSION['utilisateur'],$reponse,$question);
        $this->load->view('', $data);
    }
    public function show_offre(){
        $data=array();
        $data['data']=$this->AnnonceModel->get_offre();
        $this->load->view('', $data);
    }
    public function show_response(){
        if ($this->input->server('REQUEST_METHOD') == 'POST') {
            $dat=$this->AnnonceModel->get_question($this->input->get('id'));
            $da=0;
            $d=0;
            for($i=0;$i<count($dat);$i++){
                if($dat[$i]['reponse']==''){
                    $da=$da+$this->input->post("R".$d);
                    $d++;  
                }
            }
            $this->AnnonceModel->insert_note($da,$_SESSION['utilisateur'],$this->input->post('id'));
        }
        $data=array();
        $data['data']=$this->AnnonceModel->get_reponse($_SESSION['utilisateur'],$this->input->get('id'));
        $this->load->view('', $data);
    }
    public function show_note(){
        $data=array();
        $data['data']=$this->AnnonceModel->get_offre_candidat($this->input->get('id'));
        $this->load->view('', $data);
    }
}
